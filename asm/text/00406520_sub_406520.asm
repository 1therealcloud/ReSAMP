.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_406520
public loc_406530
public loc_40653a
.text segment byte public use32 'CODE'
_sub_406520:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 8]
cmp dword ptr [ecx + 4], eax
jne short loc_406530
or eax, 0FFFFFFFFh
ret
loc_406530:
dec eax
cmp eax, -1
jne short loc_40653a
mov eax, dword ptr [ecx + 0Ch]
dec eax
loc_40653a:
mov ecx, dword ptr [ecx]
mov eax, dword ptr [ecx + eax*4]
ret
.text ends
end
