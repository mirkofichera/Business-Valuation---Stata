use "C:\Users\mirko\OneDrive\Documenti\Varie\UNIECNM\FINANZA AZIENDALE ( )\1° ANNO-1° SEMESTRE (2-3)\Business valuation and financial planning\Valuation - Spotify\RV - SPOT\Dataset RV Spotify 3.dta", clear

*SUMMARY STATISTICS
sum peratio pegratio pbratio psratio payoutratio operatingmargin netmargin beta realizedvolatility1y de roe expectedgrowtheps , d 

*CORRELATION ANALYSIS
pwcorr peratio pegratio pbratio psratio payoutratio operatingmargin netmargin beta realizedvolatility1y de roe expectedgrowtheps , sig 
//psratio will be the multiple given the negative earnings of the observed company
//for cashflows best correlation between psratio and netmargin
//for risk best correlation between psratio and beta
//for growth best correlation between psratio and roe

*OLS Regression fase 1
reg psratio payoutratio //not significant
reg psratio operatingmargin //not significant
reg psratio netmargin //consistent and significant
reg psratio beta //consistent but not significant
reg psratio realizedvolatility1y //inconsistent and not significant
reg psratio de //inconsistent and not significant
reg psratio roe //consistent and significant
reg psratio expectedgrowtheps //inconsistent and not significant

reg psratio netmargin beta roe //best combination of variables, but beta and roe not significant

sum beta , d
gen risk=1 if beta>=1.2 & beta!=.
replace risk=0 if beta<1.2

reg psratio risk //consistent and significant
reg psratio netmargin risk roe //roe with lowest level of significance

sum roe , d
gen hg=1 if roe>=r(p50) & roe!=.
replace hg=0 if roe<r(p50)

reg psratio hg //consistent and significant
reg psratio netmargin risk hg //worse level of individual significance and overall goodness of fit

sum roe , d
gen hg1=1 if roe>=r(p75) & roe!=.
replace hg1=0 if roe<r(p75)

reg psratio hg1 //better relationship than with hg
reg psratio netmargin risk hg1 //overall improvement but worsened significance of netmargin

reg psratio netmargin risk hg1
predict predictedps,xb
predict residual, res

reg psratio risk hg1 //good overall result and significance of all variables
predict predictedps1,xb
predict residual1, res

sum residual residual1, d //both distributions kinda symmetrical and values very similar

*OLS Regression fase 2
winsor netmargin , g(wnm) p(0.05) //reasons are possible outliers and low significance in three variables regression
reg psratio wnm risk hg1 //slight overall improvement but loss of significance for risk variable

winsor psratio , g(wps) p(0.05) 
reg wps wnm risk hg1 //further overall improvement but worsened individual significance

reg wps wnm risk hg1
predict predictedps2,xb
predict residual2, res

sum residual residual1 residual2, d
//all three regressions seem to be kinda symmetrical but only the one with just two variables has significance for all the inputs







