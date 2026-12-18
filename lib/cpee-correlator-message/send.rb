# This file is part of CPEE-CORRELATOR-MESSAGE.
#
# CPEE-CORRELATOR-MESSAGE is free software: you can redistribute it and/or
# modify it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or (at your
# option) any later version.
#
# CPEE-CORRELATOR-MESSAGE is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General
# Public License for more details.
#
# You should have received a copy of the GNU General Public License along with
# CPEE-CORRELATOR-MESSAGE (file LICENSE in the main directory). If not, see
# <http://www.gnu.org/licenses/>.

module CPEE
  module Correlator
    module Message
      module SendCallback
        def self::send(callback,message,delivery="source")
          status, res = Riddl::Client.new(callback).put [
            Riddl::Parameter::Complex.new('message','application/json',JSON.generate({ "message" => message, "delivery" => delivery }))
          ]
        end
      end
    end
  end
end
