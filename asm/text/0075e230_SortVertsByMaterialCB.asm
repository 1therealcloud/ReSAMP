.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _SortVertsByMaterialCB
public loc_75e24d
public loc_75e254
public loc_75e268
.text segment byte public use32 'CODE'
_SortVertsByMaterialCB:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov ax, word ptr [edx + 4]
mov cx, word ptr [esi + 4]
cmp ax, cx
jle short loc_75e24d
mov eax, 1
pop esi
ret
loc_75e24d:
jge short loc_75e254
or eax, 0FFFFFFFFh
pop esi
ret
loc_75e254:
mov ax, word ptr [edx + 6]
mov cx, word ptr [esi + 6]
cmp ax, cx
jbe short loc_75e268
mov eax, 1
pop esi
ret
loc_75e268:
sbb eax, eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
