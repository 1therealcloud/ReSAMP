.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CBirds13NumberOfBirdsE:byte
extern _ZN6CBirds6aBirdsE:byte
extern unk_c6a8a0:byte
extern unk_c6aa87:byte
public _ZN6CBirds4InitEv
public loc_711ed0
.text segment byte public use32 'CODE'
_ZN6CBirds4InitEv:
mov eax, offset _ZN6CBirds6aBirdsE
xor ecx, ecx
jmp short loc_711ed0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_711ed0:
mov byte ptr [eax], cl
add eax, 044h
cmp eax, offset unk_c6aa87
jl short loc_711ed0
mov dword ptr ds:[_ZN6CBirds13NumberOfBirdsE], ecx
mov byte ptr ds:[unk_c6a8a0], cl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
