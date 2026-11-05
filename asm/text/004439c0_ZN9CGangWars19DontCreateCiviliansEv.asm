.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars5StateE:byte
public _ZN9CGangWars19DontCreateCiviliansEv
.text segment byte public use32 'CODE'
_ZN9CGangWars19DontCreateCiviliansEv:
mov ecx, dword ptr ds:[_ZN9CGangWars5StateE]
xor eax, eax
test ecx, ecx
setne al
ret
db 090h,090h
.text ends
end
