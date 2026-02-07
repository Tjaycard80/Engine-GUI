classdef Engine_Analysis_GUI < handle
    %UNTITLED Summary of this class goes here
    %   Detailed explanation goes here

    properties
        figure;
        Welcome;
        HeadLoss;
        HoopStress
    end

    methods

        %Constructor 
        function obj=Engine_Analysis_GUI
            %UNTITLED Construct an instance of this class
            %   Detailed explanation goes here
            CreateComponents(obj);
            CreateHeadLoss(obj);
        end

        function CreateComponents(obj)
            %create figure to house everything
            obj.figure.frame=uifigure('Name','Engine GUI','Color',[1 1 1]);

            %Create tab group and tabs
            obj.figure.TabGrid=uigridlayout(obj.figure.frame,[2 1]);
            obj.figure.TabGrid.RowHeight={'1x',50};
            obj.figure.TabGrid.ColumnWidth={'1x'};
            obj.figure.TabGrid.Padding= [0 0 0 0];
            obj.figure.TabGrid.RowSpacing=0;

            %Create Grid and box for blue kxr logo
            obj.figure.BlueBoxGrid=uigridlayout(obj.figure.TabGrid,[1 1],'BackgroundColor',[.18 .35 .53]);
            obj.figure.BlueBoxGrid.Layout.Row=2;
            obj.figure.BlueBoxGrid.RowHeight={50};
            obj.figure.BlueBoxGrid.ColumnWidth={'1x'};
            obj.figure.BlueBoxGrid.Padding     = [0 0 10 0];      
            obj.figure.BlueBoxGrid.RowSpacing  = 0;
            obj.figure.BlueBoxGrid.ColumnSpacing = 0;

            obj.figure.BlueKXRLogo=uiimage( obj.figure.BlueBoxGrid,'HorizontalAlignment','right','VerticalAlignment','center');
            obj.figure.BlueKXRLogo.ImageSource='BlueKXRLogo.png';
            obj.figure.BlueKXRLogo.Layout.Row = 1;
            obj.figure.BlueKXRLogo.Layout.Column = 1;
            obj.figure.BlueKXRLogo.ScaleMethod='fit';

            obj.figure.TabGroup = uitabgroup(obj.figure.TabGrid);
            obj.figure.TabGroup.Layout.Row=1;
            obj.figure.TabGroup.Layout.Column=1;
            obj.Welcome.WelcomeTab=uitab(obj.figure.TabGroup,'Title','Welcome!');
            obj.HeadLoss.HeadLossTab=uitab(obj.figure.TabGroup,'Title','Head Loss');
            obj.HoopStress.HoopStressTab=uitab(obj.figure.TabGroup,'Title','Hoop Stress');


            %Create main grid 
            obj.figure.MainGrid=uigridlayout(obj.Welcome.WelcomeTab,[1 2]);
            obj.figure.MainGrid.ColumnWidth={'1x' '1x'};
            obj.figure.MainGrid.RowHeight={'1x'};
            obj.figure.MainGrid.BackgroundColor = obj.figure.frame.Color;

            %Create welcome text

            obj.Welcome.WelcomeTextGrid=uigridlayout(obj.figure.MainGrid,[2 1]);
            obj.Welcome.WelcomeTextGrid.Layout.Column=1;
            obj.Welcome.WelcomeTextGrid.Padding=[10 0 10 0];
            obj.Welcome.WelcomeTextGrid.ColumnWidth={'1x'};
            obj.Welcome.WelcomeTextGrid.RowHeight={250,'fit'};
            obj.Welcome.WelcomeTextGrid.BackgroundColor = obj.figure.frame.Color;

            obj.Welcome.FirstLine = uilabel(obj.Welcome.WelcomeTextGrid, 'Text', 'Welcome!','FontColor','black','HorizontalAlignment','center','FontWeight','bold','VerticalAlignment','bottom');
            obj.Welcome.FirstLine.Layout.Row=1;
            obj.Welcome.FirstLine.FontSize = 40;

            obj.Welcome.TextBox = uilabel( obj.Welcome.WelcomeTextGrid,'FontColor','black','FontSize',20,'HorizontalAlignment','Center');
            obj.Welcome.TextBox.Layout.Row=2;
            obj.Welcome.TextBox.Text = sprintf("This GUI is design to help you with your fluid needs\n Developed by Bi-Prop 25/26");
            obj.Welcome.TextBox.BackgroundColor = 'none';

            %Axis for image 
            obj.Welcome.PictureAxis=uiaxes( obj.figure.MainGrid);
            obj.Welcome.PictureAxis.Layout.Column=2;
            imshow('kxr.png', 'Parent', obj.Welcome.PictureAxis);
        end

        function CreateHeadLoss(obj)
            %Create grid for panels 
            obj.HeadLoss.MainGrid=uigridlayout(obj.HeadLoss.HeadLossTab,[1 2]);
            obj.HeadLoss.ButtonPanel=uipanel(obj.HeadLoss.MainGrid,"Title","Head Loss Calculations");
            obj.HeadLoss.GraphPanel=uipanel(obj.HeadLoss.MainGrid,"Title","Head Loss Graph");
            obj.HeadLoss.GraphPanel.Layout.Column=2;

            %Create main grid for inputs on left panel
            obj.HeadLoss.InputGrid=uigridlayout(obj.HeadLoss.ButtonPanel,[3,1]);
            obj.HeadLoss.InputGrid.RowHeight={'fit','fit','1x'};
            obj.HeadLoss.InputGrid.ColumnWidth={'1x'};

            %Create main grid for graphs on the right panel
            obj.HeadLoss.GraphGrid=uigridlayout(obj.HeadLoss.GraphPanel,[2,1]);
            obj.HeadLoss.GraphGrid.RowHeight={'1x','1x'};
            obj.HeadLoss.GraphGrid.ColumnWidth={'1x'};

            %Create properties grid
            obj.HeadLoss.PropertiesGrid=uigridlayout(obj.HeadLoss.InputGrid,[3,4]);
            obj.HeadLoss.PropertiesGrid.RowHeight={'fit','fit','fit',};
            obj.HeadLoss.PropertiesGrid.ColumnWidth={'fit','fit','fit','fit',};

            %Create grid for table
            obj.HeadLoss.TableGrid=uigridlayout(obj.HeadLoss.InputGrid,[3,1]);
            obj.HeadLoss.TableGrid.Layout.Row=2;
            obj.HeadLoss.TableGrid.RowHeight={'fit','fit','fit'};
            obj.HeadLoss.TableGrid.ColumnWidth={'fit'};

            %Create grid for calculation outputs
            obj.HeadLoss.CalculationOutputGrid=uigridlayout(obj.HeadLoss.InputGrid,[2,1]);
            obj.HeadLoss.CalculationOutputGrid.Layout.Row=3;
            obj.HeadLoss.CalculationOutputGrid.RowHeight={'fit','1x',};
            obj.HeadLoss.CalculationOutputGrid.ColumnWidth={'1x'};




            

            %Fuel/Oxidizer selection 
           
            obj.HeadLoss.FuelLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Fuel:');
            obj.HeadLoss.FuelLabel.Layout.Column=1;
            obj.HeadLoss.FuelDropDown=uidropdown(obj.HeadLoss.PropertiesGrid,"Items",{'Select Your Fuel','Propane','Ethanol'});
            obj.HeadLoss.FuelDropDown.Layout.Column=2;
            obj.HeadLoss.FuelDropDown.ValueChangedFcn=@(src,event)UpdateFuel(obj);
            obj.HeadLoss.OxidizerLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Oxidizer:');
            obj.HeadLoss.OxidizerLabel.Layout.Column=3;
            obj.HeadLoss.OxidizerDropDown=uidropdown(obj.HeadLoss.PropertiesGrid,"Items",{'Select Your Oxidizer','Nitrous(gas)','Nitrous(liquid)'});
            obj.HeadLoss.OxidizerDropDown.Layout.Column=4;
            obj.HeadLoss.OxidizerDropDown.ValueChangedFcn=@(src,event)UpdateOx(obj);


            %Mass flow row(fuel/oxidizer)
            obj.HeadLoss.FuelMassFlowLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Mass Flow(Fuel):');
            obj.HeadLoss.FuelMassFlowLabel.Layout.Row=2;
            obj.HeadLoss.FuelMassFlowLabel.Layout.Column=1;
            obj.HeadLoss.FuelMassFlowEditLabel=uieditfield(obj.HeadLoss.PropertiesGrid,'Placeholder','Value(kg/s)');
            obj.HeadLoss.FuelMassFlowEditLabel.Layout.Row=2;
            obj.HeadLoss.FuelMassFlowEditLabel.Layout.Column=2;
            obj.HeadLoss.FuelMassFlowEditLabel.ValueChangedFcn=@(src,event)UpdateFuelMdot(obj);
            
            obj.HeadLoss.OxMassFlowLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Mass Flow(Oxidizer):');
            obj.HeadLoss.OxMassFlowLabel.Layout.Row=2;
            obj.HeadLoss.OxMassFlowLabel.Layout.Column=3;
            obj.HeadLoss.OxMassFlowEditLabel=uieditfield(obj.HeadLoss.PropertiesGrid,'Placeholder','Value(kg/s)');
            obj.HeadLoss.OxMassFlowEditLabel.Layout.Row=2;
            obj.HeadLoss.OxMassFlowEditLabel.Layout.Column=4;
            obj.HeadLoss.OxMassFlowEditLabel.ValueChangedFcn=@(src,event)UpdateOxMdot(obj);

            %Pipe size
            obj.HeadLoss.PipeIDLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Pipe Diameter(Inner):');
            obj.HeadLoss.PipeIDLabel.Layout.Row=3;
            obj.HeadLoss.PipeIDLabel.Layout.Column=1;
            obj.HeadLoss.PipeIDEditLabel=uieditfield(obj.HeadLoss.PropertiesGrid,'Placeholder','Value(in)');
            obj.HeadLoss.PipeIDEditLabel.Layout.Row=3;
            obj.HeadLoss.PipeIDEditLabel.Layout.Column=2;
            obj.HeadLoss.PipeIDEditLabel.ValueChangedFcn=@(src,event)UpdatePipeID(obj);

            
            obj.HeadLoss.PipeLengthLabel=uilabel(obj.HeadLoss.PropertiesGrid,'Text','Pipe Length:');
            obj.HeadLoss.PipeLengthLabel.Layout.Row=3;
            obj.HeadLoss.PipeLengthLabel.Layout.Column=3;
            obj.HeadLoss.PipeLengthEditLabel=uieditfield(obj.HeadLoss.PropertiesGrid,'Placeholder','Value(in)');
            obj.HeadLoss.PipeLengthEditLabel.Layout.Row=3;
            obj.HeadLoss.PipeLengthEditLabel.Layout.Column=4;
            obj.HeadLoss.PipeLengthEditLabel.ValueChangedFcn=@(src,event)UpdatePipeLength(obj);

            %Valve table 
            obj.HeadLoss.ValveTableTitle=uilabel(obj.HeadLoss.TableGrid,'Text',"Valve Tabel:",'FontWeight','bold');
            obj.HeadLoss.ValveTable=uitable(obj.HeadLoss.TableGrid);
            obj.HeadLoss.ValveTable.Layout.Row=2;
            obj.HeadLoss.ValveTable.ColumnName={"Valve Name","CV Value","Fuel Line","Enable"};
            obj.HeadLoss.ValveTable.ColumnWidth={180,70,150,85};
            obj.HeadLoss.ValveTable.ColumnEditable= true;
            EmptyRow={' ',' ',' ',' '};
            obj.HeadLoss.ValveTable.Data=[EmptyRow;EmptyRow;EmptyRow];

            %Valve table buttons
            obj.HeadLoss.TableButtonGrid=uigridlayout(obj.HeadLoss.TableGrid,[1,3]);
            obj.HeadLoss.TableButtonGrid.ColumnWidth={'fit','fit','fit'};
            obj.HeadLoss.TableButtonGrid.Layout.Row=3;
            obj.HeadLoss.AddRowButton=uibutton(obj.HeadLoss.TableButtonGrid,'Text','Add Row');
            obj.HeadLoss.AddRowButton.Layout.Column=1;
            obj.HeadLoss.AddRowButton.ButtonPushedFcn=@(src,event)TableAddRow(obj);
            obj.HeadLoss.DeleteRowButton=uibutton(obj.HeadLoss.TableButtonGrid,'Text','Delete Last Row');
            obj.HeadLoss.DeleteRowButton.ButtonPushedFcn=@(src,event)TableDeleteRow(obj);
            obj.HeadLoss.DeleteRowButton.Layout.Column=2;
            obj.HeadLoss.CalculateHeadLoss=uibutton(obj.HeadLoss.TableButtonGrid,'Text','Calculate Head Loss');
            obj.HeadLoss.CalculateHeadLoss.ButtonPushedFcn=@(src,event)CalculateHeadLoss(obj);
            obj.HeadLoss.CalculateHeadLoss.Layout.Column=3;

            %Calculation Outputs
            obj.HeadLoss.CalculationOutputLabel=uilabel(obj.HeadLoss.CalculationOutputGrid,'Text',"Calculation Outputs:",'FontWeight','bold');
            obj.HeadLoss.CalculationOutputText=uitextarea(obj.HeadLoss.CalculationOutputGrid,'Editable','off');
            obj.HeadLoss.CalculationOutputText.Layout.Row=2;

            %Add Grid
            obj.HeadLoss.FuelAxis=uiaxes(obj.HeadLoss.GraphGrid);
            obj.HeadLoss.FuelAxis.Layout.Row=1;
            title(obj.HeadLoss.FuelAxis,'Cumulative Pressure vs. Distance Along Pipe(Fuel)');
            xlabel(obj.HeadLoss.FuelAxis,'Distance Along Pipe (in)');
            ylabel(obj.HeadLoss.FuelAxis,'Pressure (psi)');
            obj.HeadLoss.OxAxis=uiaxes(obj.HeadLoss.GraphGrid);
            obj.HeadLoss.OxAxis.Layout.Row=2;
            title(obj.HeadLoss.OxAxis,'Cumulative Pressure vs. Distance Along Pipe(Fuel)');
            xlabel(obj.HeadLoss.OxAxis,'Distance Along Pipe (in)');
            ylabel(obj.HeadLoss.OxAxis,'Pressure (psi)');





        end 

        function UpdateFuel(obj)
            value=obj.HeadLoss.FuelDropDown.Value;

            switch value 
                case 'Propane'
                    obj.HeadLoss.Properties.FuelPressure=1034214; %Pa
                    obj.HeadLoss.Properties.FuelTemp= 294;%K
                    obj.HeadLoss.Properties.FuelR=188.55; %J/(kg·K) Specific
                    obj.HeadLoss.Properties.FuelMu=8.3e-6; %viscosity 
            end 

        end 

        function UpdateOx(obj)
            value=obj.HeadLoss.OxidizerDropDown.Value;

            switch value
                case 'Nitrous(gas)'
                    obj.HeadLoss.Properties.OxPressure=5171070;%Pa
                    obj.HeadLoss.Properties.OxTemp= 294;%K
                    obj.HeadLoss.Properties.OxR=188.91;%J/(kg·K) Specific
                    obj.HeadLoss.Properties.OxMu=1.5e-5; %viscosity 
            end

        end 
        
        function UpdateFuelMdot(obj)
            obj.HeadLoss.Properties.FuelMdot=str2double(obj.HeadLoss.FuelMassFlowEditLabel.Value);
        end

        function UpdateOxMdot(obj)
            obj.HeadLoss.Properties.OxMdot=str2double(obj.HeadLoss.OxMassFlowEditLabel.Value);
        end 
   
        function UpdatePipeID(obj)
            obj.HeadLoss.Properties.PipeID=str2double(obj.HeadLoss.PipeIDEditLabel.Value);
        end 

        function UpdatePipeLength(obj)
            obj.HeadLoss.Properties.PipeLength=str2double(obj.HeadLoss.PipeIDEditLabel.Value);
        end 
        
        function TableAddRow(obj)
            EmptyRow={' ',' ',' ',' '};
            obj.HeadLoss.ValveTable.Data=[obj.HeadLoss.ValveTable.Data;EmptyRow];
        end 

        function TableDeleteRow(obj)
            obj.HeadLoss.ValveTable.Data(end,:)=[];
        end

        function CalculateHeadLoss(obj)
            DarcyWeisbach(obj);
            DisplayHeadloss(obj);

        end 

        function DarcyWeisbach(obj)

            %Calculate Density for fuel/ox
            FuelDensity=obj.HeadLoss.Properties.FuelPressure/(obj.HeadLoss.Properties.FuelTemp*obj.HeadLoss.Properties.FuelR);
            OxDensity=obj.HeadLoss.Properties.OxPressure/(obj.HeadLoss.Properties.OxTemp*obj.HeadLoss.Properties.OxR);

            %Calculate Area
            Area=((pi*obj.HeadLoss.Properties.PipeID^2)/4)/1550; %convert to m^2

            %Calculate Velocity 
            FuelVelocity=obj.HeadLoss.Properties.FuelMdot/(FuelDensity*Area);
            OxVelocity=obj.HeadLoss.Properties.OxMdot/(OxDensity*Area);

            %Calculate Reynolds Number
            FuelReynolds=(FuelDensity*FuelVelocity*obj.HeadLoss.Properties.PipeID)/obj.HeadLoss.Properties.FuelMu;
            OxReynolds=(OxDensity*OxVelocity*obj.HeadLoss.Properties.PipeID)/obj.HeadLoss.Properties.OxMu;

            %caclulate friction factor if flow is laminar
            if FuelReynolds<2300,FuelFrictionFactor=FuelReynolds/64;end
            if OxReynolds<2300,OxFrictionFactor=OxReynolds/64;end

            %turbulent
            if FuelReynolds>=2300
                %assuming 316 stainless steel
                eps = 1.5e-6;  

                %calculate friction factor
                FuelFrictionFactor= 0.25 / ( log10( (eps/(3.7*obj.HeadLoss.Properties.PipeID)) + (5.74/(FuelReynolds^0.9)) )^2 );
            end 

            if OxReynolds>=2300
                %assuming 316 stainless steel
                eps = 1.5e-6;  

                %calculate friction factor
                OxFrictionFactor= 0.25 / ( log10( (eps/(3.7*obj.HeadLoss.Properties.PipeID)) + (5.74/(OxReynolds^0.9)) )^2 );
            end 

            %Store varibles in struct
            obj.HeadLoss.Properties.PipeArea=Area;
            obj.HeadLoss.Properties.FuelFrictionFactor=FuelFrictionFactor;
            obj.HeadLoss.Properties.FuelReynolds=FuelReynolds;
            obj.HeadLoss.Properties.FuelVelocity=FuelVelocity;
            obj.HeadLoss.Properties.FuelDensity=FuelDensity;
            obj.HeadLoss.Properties.OxFrictionFactor=OxFrictionFactor;
            obj.HeadLoss.Properties.OxReynolds=OxReynolds;
            obj.HeadLoss.Properties.OxVelocity=OxVelocity;
            obj.HeadLoss.Properties.OxDensity=OxDensity;

            %Calculate major head loss
            obj.HeadLoss.Properties.FuelMajorHeadLoss=FuelFrictionFactor*((obj.HeadLoss.Properties.PipeLength/39.37)/obj.HeadLoss.Properties.PipeID)*(FuelVelocity^2/(2*9.81));
            obj.HeadLoss.Properties.OxMajorHeadLoss=OxFrictionFactor*((obj.HeadLoss.Properties.PipeLength/39.37)/obj.HeadLoss.Properties.PipeID)*(OxVelocity^2/(2*9.81));

            %Convert to pressure
            obj.HeadLoss.Properties.FuelMajorHeadLoss=(obj.HeadLoss.Properties.FuelMajorHeadLoss*FuelDensity*9.81)/6895; %convert to psi
            obj.HeadLoss.Properties.OxMajorHeadLoss=(obj.HeadLoss.Properties.OxMajorHeadLoss*OxDensity*9.81)/6895; %convert to psi

            %Now calculate minor headloss though each valve 

            %grab number of valves/fittings
            NumValves=size(obj.HeadLoss.ValveTable.Data,1);

            %Create arrays to be appended to
            obj.HeadLoss.Properties.FuelMinorHeadLoss=[];
            obj.HeadLoss.Properties.FuelMinorHeadLossName=strings(0,1);
            obj.HeadLoss.Properties.OxMinorHeadLoss=[];
            obj.HeadLoss.Properties.OxMinorHeadLossName=strings(0,1);


            %Calculate headloss in valves
            for i=1:NumValves
                %Check to see if valve is enabled, if not then skip
                if string(obj.HeadLoss.ValveTable.Data{i,4})=='No',continue; end

                %See what line the valve is on
                LineType=string(obj.HeadLoss.ValveTable.Data{i,3});
                
           
                %Calculate headloss base on what feedline 
                if LineType==obj.HeadLoss.FuelDropDown.Value
                    FuelLossCoeff=(2*9.81*Area^2)/FuelDensity*str2double(obj.HeadLoss.ValveTable.Data{i,2});
                    headloss=FuelLossCoeff*(FuelVelocity^2/(2*9.81));
                    headloss=(FuelDensity*9.81*headloss)/6895; %convert to psi
                    obj.HeadLoss.Properties.FuelMinorHeadLoss(end+1)=headloss;
                    obj.HeadLoss.Properties.FuelMinorHeadLossName(end+1)=string(obj.HeadLoss.ValveTable.Data{i,1});
                end

                if LineType==obj.HeadLoss.OxidizerDropDown.Value
                    OxLossCoeff=(2*9.81*Area^2)/OxDensity*str2double(obj.HeadLoss.ValveTable.Data{i,2});
                    headloss=OxLossCoeff*(OxVelocity^2/(2*9.81));
                    headloss=(OxDensity*9.81*headloss)/6895; %convert to psi
                    obj.HeadLoss.Properties.OxMinorHeadLoss(end+1)=headloss;
                    obj.HeadLoss.Properties.OxMinorHeadLossName(end+1)=obj.HeadLoss.ValveTable.Data{i,1};


                end

            end 


        end 

        function DisplayHeadloss(obj)
            
            
            obj.HeadLoss.CalculationOutputText.Value=strings(1);
            cla( obj.HeadLoss.FuelAxis);
            cla( obj.HeadLoss.OxAxis);




            %Calculate total headloss in both feedline
            FuelTotalHeadLoss=obj.HeadLoss.Properties.FuelMajorHeadLoss+sum(obj.HeadLoss.Properties.FuelMinorHeadLoss);
            OxTotalHeadLoss=obj.HeadLoss.Properties.OxMajorHeadLoss+sum(obj.HeadLoss.Properties.OxMinorHeadLoss);
            
            %sort fuel valves for output
            SubTextFuel="Total pressure loss from valves in "+obj.HeadLoss.FuelDropDown.Value+" feedline is: "+sum(obj.HeadLoss.Properties.FuelMinorHeadLoss)+" psi"+newline;
            for i=1:size(obj.HeadLoss.Properties.FuelMinorHeadLossName,2)
                SubTextFuel=SubTextFuel+"Pressure loss in "+obj.HeadLoss.Properties.FuelMinorHeadLossName(i)+" is: "+obj.HeadLoss.Properties.FuelMinorHeadLoss(i)+ " psi"+newline;
            end 

            %sort ox valves for output
            SubTextOx="Total pressure loss from valves in "+obj.HeadLoss.OxidizerDropDown.Value+" feedline is: "+sum(obj.HeadLoss.Properties.OxMinorHeadLoss)+" psi"+newline;
            for i=1:size(obj.HeadLoss.Properties.OxMinorHeadLossName,2)
                SubTextOx=SubTextOx+"Pressure loss in "+obj.HeadLoss.Properties.OxMinorHeadLossName(i)+" is: "+obj.HeadLoss.Properties.OxMinorHeadLoss(i)+ " psi"+newline;
            end 



            OutputText="Total pressue loss for " +obj.HeadLoss.FuelDropDown.Value+" feedline is: "+FuelTotalHeadLoss+" psi" +newline+...
                        "Major pressure loss from friction for "+obj.HeadLoss.FuelDropDown.Value+" feedline is: "+obj.HeadLoss.Properties.FuelMajorHeadLoss+" psi" +newline+newline+...
                        SubTextFuel+newline+...
                        "Total pressue loss for " +obj.HeadLoss.OxidizerDropDown.Value+" feedline is: "+OxTotalHeadLoss+" psi" +newline+...
                        "Major pressure loss from friction for "+obj.HeadLoss.OxidizerDropDown.Value+" feedline is: "+obj.HeadLoss.Properties.OxMajorHeadLoss+" psi" +newline+newline+...
                         SubTextOx;


            obj.HeadLoss.CalculationOutputText.Value=OutputText;
            
            %Distance Array
            Xarray=linspace(0,obj.HeadLoss.Properties.PipeLength,20);

            %Create array for pressure loss at different distances 
            FuelArray= obj.HeadLoss.Properties.FuelFrictionFactor.*((Xarray./39.37)./obj.HeadLoss.Properties.PipeID).*( obj.HeadLoss.Properties.FuelVelocity^2/(2*9.81));
            OxArray= obj.HeadLoss.Properties.OxFrictionFactor.*((Xarray./39.37)./obj.HeadLoss.Properties.PipeID).*( obj.HeadLoss.Properties.OxVelocity^2/(2*9.81));

            FuelArray=FuelArray./6895;
            OxArray=OxArray./6895;

            
            
            hold(obj.HeadLoss.FuelAxis,"on");
            stairs(obj.HeadLoss.FuelAxis,Xarray,FuelArray);
            plot(obj.HeadLoss.FuelAxis,Xarray,FuelArray);
            hold(obj.HeadLoss.FuelAxis,"off");

            hold(obj.HeadLoss.OxAxis,"on");
            stairs(obj.HeadLoss.OxAxis,Xarray,OxArray);
            plot(obj.HeadLoss.OxAxis,Xarray,OxArray);
            hold(obj.HeadLoss.OxAxis,"off");

            
        



        end 
    
    
    
    end
end