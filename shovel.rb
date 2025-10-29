require 'benchmark'
  DAY   = 0
  NIGHT = 100000
  Benchmark.bmbm do |mark|
    mark.report("the '<<' koan: reuse the string, allow it to grow... \n\t"   ){
      (DAY..NIGHT).inject(""){|om,i| om << "OM NOM NOM NOM\n"}
    }
    mark.report("the '+=' koan: create new string, allow them to grow... \n\t"){
      (DAY..NIGHT).inject(""){|om,i| om += "OM NOM NOM NOM\n"}
    }
  end