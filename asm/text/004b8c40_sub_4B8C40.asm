.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B8C40
public loc_4b8c50
.text segment byte public use32 'CODE'
_sub_4B8C40:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4b8c50
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4b8c50:
mov dword ptr [esi + 8], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
