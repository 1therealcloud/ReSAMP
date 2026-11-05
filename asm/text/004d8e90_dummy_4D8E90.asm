.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4D8E90
.text segment byte public use32 'CODE'
dummy_4D8E90:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [ecx + 0B38h]
mov ecx, 096h
rep movsd
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
