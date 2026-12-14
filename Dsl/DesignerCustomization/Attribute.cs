using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    public partial class Attribute
    {
        string GetTypeNameValue()
        {
            return string.Format("{0} : {1}", this.Name, this.DataType);
        }
        void SetTypeNameValue(string value)
        {
        }
    }
}
