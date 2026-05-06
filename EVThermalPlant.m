classdef EVThermalPlant < handle
    % EVTHERMALPLANT Object-Oriented Physics Engine for EV Battery Simulation
    % Handles thermodynamics, sensor math, and actuator states independently of the UI.

    properties (SetAccess = private)
        % State Variables
        Current_Temp (1,1) double
        Coolant_Temp (1,1) double = 25;
        Pump_V       (1,1) double = 0;
        FlowRate     (1,1) double = 0;
        Power        (1,1) double = 0;
        
        % Component Constants
        R25 = 10000; 
        Beta = 3950; 
        R_fixed = 10000; 
        V_ref = 5;
        Kv = 5; 
        Deadband_V = 1.5;
        Convection_Coeff = 0.0005;
    end
    
    methods
        % Constructor: Initializes the plant
        function obj = EVThermalPlant(initial_temp)
            obj.Current_Temp = initial_temp;
        end
        
        % Allow the UI to manually override the temperature when the user drags the knob
        function forceTemperature(obj, new_temp)
            obj.Current_Temp = new_temp;
        end

        % Method 1: Update Actuator State
        function updateActuator(obj, voltage)
            obj.Pump_V = voltage;
            if voltage < obj.Deadband_V
                obj.FlowRate = 0;
                obj.Power = 0;
            else
                obj.FlowRate = obj.Kv * (voltage - obj.Deadband_V);
                obj.Power = (voltage^2) / 50;
            end
        end
        
        % Method 2: Step the Thermodynamic Physics (Newton's Law)
        function delta_T = stepDynamics(obj, is_delayed)
            delta_T = 0;
            if obj.FlowRate > 0 && ~is_delayed
                delta_T = -obj.Convection_Coeff * obj.FlowRate * (obj.Current_Temp - obj.Coolant_Temp);
                obj.Current_Temp = obj.Current_Temp + delta_T;
            end
        end
        
        % Method 3: Get NTC Sensor Readings
        function [R_thermistor, Sensitivity] = getSensorData(obj)
            Temp_K = obj.Current_Temp + 273.15;
            R_thermistor = obj.R25 * exp(obj.Beta * (1/Temp_K - 1/298.15));
            V_sensor = obj.V_ref * (R_thermistor / (R_thermistor + obj.R_fixed));
            
            % Calculate Sensitivity dynamically
            T_step = Temp_K + 0.1;
            R_step = obj.R25 * exp(obj.Beta * (1/T_step - 1/298.15));
            V_step = obj.V_ref * (R_step / (R_step + obj.R_fixed));
            Sensitivity = (V_sensor - V_step) / 0.1 * 1000; % in mV/°C
        end
    end
end