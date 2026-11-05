.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _Z13FindPlayerPedi
public loc_56e21f
.text segment byte public use32 'CODE'
_Z13FindPlayerPedi:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_56e21f
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
loc_56e21f:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
ret
db 090h,090h,090h,090h
.text ends
end
