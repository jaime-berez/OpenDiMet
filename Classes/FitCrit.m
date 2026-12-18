classdef FitCrit < int32
    % FITCRIT Enumeration of feature fitting criteria.
    %
    %   Syntax
    %     fitCrit = FitCrit.LeastSquares
    %     fitCrit = FitCrit.MinimumTotalDistance
    %     fitCrit = FitCrit.ConstrainedLeastSquares
    %     fitCrit = FitCrit.ConstrainedMinimumTotalDistance
    %     fitCrit = FitCrit.MiniMax
    %     fitCrit = FitCrit.MinimumCircumscribed
    %     fitCrit = FitCrit.MaximumInscribed
    %     fitCrit = FitCrit.WeightedLeastSquares
    %
    %   Enumeration Members
    %     LeastSquares - L2 fit that minimizes the sum of squared residuals
    %     MinimumTotalDistance - L1 fit that minimizes the sum of absolute residuals
    %     ConstrainedLeastSquares - One-sided constrained L2 fit using a reference direction
    %     ConstrainedMinimumTotalDistance - One-sided constrained L1 fit using a reference direction
    %     MiniMax - Minimum-zone or Chebyshev fit that minimizes the maximum absolute residual
    %     MinimumCircumscribed - Smallest enclosing associated feature
    %     MaximumInscribed - Largest inscribed associated feature
    %     WeightedLeastSquares - Least-squares fit with weighted data points
    %
    %   Example
    %     fitCrit = FitCrit.LeastSquares;

    enumeration
        LeastSquares (1)
        MinimumTotalDistance (2)
        ConstrainedLeastSquares (3)
        ConstrainedMinimumTotalDistance (4)
        MiniMax (5)
        MinimumCircumscribed (6)
        MaximumInscribed (7)
        WeightedLeastSquares (8)
    end

    methods
        function geometryTypes = supportedGeometries(fitCrit)
            % SUPPORTEDGEOMETRIES Return the geometries supported by a fitting criterion.
            %
            %   Syntax
            %     geometryTypes = supportedGeometries(fitCrit)
            %
            %   Input Arguments
            %     fitCrit - Fitting criterion
            %       FitCrit enumeration
            %
            %   Output Arguments
            %     geometryTypes - Supported geometry names
            %       string array
            %
            %   Example
            %     geometryTypes = FitCrit.LeastSquares.supportedGeometries();

            switch fitCrit
                case FitCrit.LeastSquares
                    geometryTypes = ["Line","Plane","Circle","Sphere","Cylinder","Cone"];
                case FitCrit.MinimumTotalDistance
                    geometryTypes = ["Line","Plane","Circle","Sphere","Cylinder","Cone"];
                case FitCrit.ConstrainedLeastSquares
                    geometryTypes = ["Line","Plane"];
                case FitCrit.ConstrainedMinimumTotalDistance
                    geometryTypes = ["Line","Plane"];
                case FitCrit.MiniMax
                    geometryTypes = ["Line","Plane","Circle","Sphere","Cylinder","Cone"];
                case FitCrit.MinimumCircumscribed
                    geometryTypes = ["Circle","Sphere","Cylinder"];
                case FitCrit.MaximumInscribed
                    geometryTypes = ["Circle","Sphere","Cylinder"];
                case FitCrit.WeightedLeastSquares
                    geometryTypes = ["Line","Plane","Circle","Sphere","Cylinder","Cone"];
                otherwise
                    geometryTypes = string.empty;
            end
        end
    end

    methods (Static)

        function isFitImplemented = isImplemented(fitCrit, geometryType)
            % ISIMPLEMENTED Determine whether a fitting criterion is implemented for a geometry.
            %
            %   Syntax
            %     isFitImplemented = FitCrit.isImplemented(fitCrit, geometryType)
            %
            %   Input Arguments
            %     fitCrit - Fitting criterion
            %       FitCrit enumeration
            %     geometryType - Geometric feature type
            %       string scalar | character vector
            %
            %   Output Arguments
            %     isFitImplemented - True if the fitting criterion is implemented for the geometry
            %       logical scalar
            %
            %   Example
            %     isFitImplemented = FitCrit.isImplemented(FitCrit.ConstrainedLeastSquares, "Plane");
            
            switch fitCrit
                case FitCrit.LeastSquares
                    isFitImplemented = ismember(geometryType, ["Line","Plane","Circle","Sphere","Cylinder","Cone"]);
                case FitCrit.MinimumTotalDistance
                    isFitImplemented = false;
                case FitCrit.ConstrainedLeastSquares
                    isFitImplemented = ismember(geometryType, ["Line","Plane"]);
                case FitCrit.ConstrainedMinimumTotalDistance
                    isFitImplemented = ismember(geometryType, ["Line","Plane"]);
                case FitCrit.MiniMax
                    isFitImplemented = false;
                case FitCrit.MinimumCircumscribed
                    isFitImplemented = false;
                case FitCrit.MaximumInscribed
                    isFitImplemented = false;
                case FitCrit.WeightedLeastSquares
                    isFitImplemented = false;
                otherwise
                    isFitImplemented = false;
            end
        end

        function implementedCriteria = implemented()
            % IMPLEMENTED Return the list of fitting criteria currently implemented.
            %
            %   Syntax
            %     implementedCriteria = FitCrit.implemented()
            %
            %   Output Arguments
            %     implementedCriteria - Implemented fitting criteria
            %       FitCrit array
            %
            %   Example
            %     implementedCriteria = FitCrit.implemented();

            implementedCriteria = [ ...
                FitCrit.LeastSquares, ...
                FitCrit.ConstrainedLeastSquares, ...
                FitCrit.ConstrainedMinimumTotalDistance];
        end

        function unimplementedCriteria = unimplemented()
            % UNIMPLEMENTED Return the list of fitting criteria not yet implemented.
            %
            %   Syntax
            %     unimplementedCriteria = FitCrit.unimplemented()
            %
            %   Output Arguments
            %     unimplementedCriteria - Unimplemented fitting criteria
            %       FitCrit array
            %
            %   Example
            %     unimplementedCriteria = FitCrit.unimplemented();
            
            unimplementedCriteria = [ ...
                FitCrit.MinimumTotalDistance, ...
                FitCrit.MiniMax, ...
                FitCrit.MinimumCircumscribed, ...
                FitCrit.MaximumInscribed, ...
                FitCrit.WeightedLeastSquares];
        end
    end
end
