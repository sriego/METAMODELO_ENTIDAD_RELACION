using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    public partial class Left_Re_En
    {
        string GetLeft_CardinalityCalcValue()
        {
            //return string.Format("Cardinality: {0}", this.Left_Cardinality);
            switch (this.Left_Cardinality)
            {
                case CardinalityEnum.ZeroToOne:  
                    return "0..1";

                case CardinalityEnum.OneToOne:
                    return "1..1";

                case CardinalityEnum.ZeroToMany:
                    return "0..N";

                case CardinalityEnum.OneToMany:
                    return "1..N";

                default:
                    return ""; 
            }
        }
        void SetLeft_CardinalityCalcValue(string value)
        { 
        }
       

    }
}
