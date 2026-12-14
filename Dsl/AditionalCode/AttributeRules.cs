using Microsoft.VisualStudio.Modeling;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    [RuleOn(typeof(Attribute), FireTime = TimeToFire.TopLevelCommit)]
    public class AttributeTypeChangeRule : ChangeRule
    {
        public override void ElementPropertyChanged(ElementPropertyChangedEventArgs e)
        {
            base.ElementPropertyChanged(e);

            if (e.DomainProperty.Name != "DataType") return;

            Attribute attr = e.ModelElement as Attribute;
            if (attr == null || attr.DomainConstraint == null) return;

           
            bool esInvalido = false;


            if (attr.DataType == DataTypesEnum.String)
            {
                if (!(attr.DomainConstraint is EnumConstraint|| attr.DomainConstraint is LenghtConstraint)) esInvalido = true;
            }

            else if (attr.DataType == DataTypesEnum.Integer || attr.DataType == DataTypesEnum.Double)
            {
               
                if (!(attr.DomainConstraint is RangeConstraint)) esInvalido = true;
            }
            else if (attr.DataType == DataTypesEnum.Date)
            {
                 if (!(attr.DomainConstraint is DateConstraint)) esInvalido = true;
            }

            if (esInvalido)
            {
                attr.DomainConstraint.Delete();
            }
        }
    }
}
