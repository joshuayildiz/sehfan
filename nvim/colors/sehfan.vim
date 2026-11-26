lua << EOF
package.loaded['sehfan'] = nil
package.loaded['sehfan.util'] = nil
package.loaded['sehfan.colors'] = nil
package.loaded['sehfan.theme'] = nil
package.loaded['sehfan.functions'] = nil

require('sehfan').setup()
EOF
