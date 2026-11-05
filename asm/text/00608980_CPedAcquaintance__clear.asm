.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPedAcquaintance__clear
public loc_608997
.text segment byte public use32 'CODE'
CPedAcquaintance__clear:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [ecx + esi*4]
db 085h,0D0h ; test eax, edx
je short loc_608997
not eax
and eax, edx
mov dword ptr [ecx + esi*4], eax
loc_608997:
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
