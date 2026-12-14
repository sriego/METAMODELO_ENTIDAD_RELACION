using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    public partial class Right_Re_En
    {
        string GetRight_CardinalityCalcValue()
        {
            //return string.Format("Cardinality: {0}", this.Right_Cardinality);
            switch (this.Right_Cardinality)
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
        void SetRight_CardinalityCalcValue(string value)
        {
        }
        /*string GetRight_RoleCalcValue()
        {
            return string.Format("Role: {0}", this.Right_Role);
        }
        void SetRight_RoleCalcValue(string value)
        {
        }*/
    }
}
