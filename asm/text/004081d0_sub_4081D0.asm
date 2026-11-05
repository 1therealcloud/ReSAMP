.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4081D0
public loc_4081e2
.text segment byte public use32 'CODE'
_sub_4081D0:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_4081e2
xor eax, eax
ret 4
loc_4081e2:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
ret 4
db 090h,090h,090h
.text ends
end
