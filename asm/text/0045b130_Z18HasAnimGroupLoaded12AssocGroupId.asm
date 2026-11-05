.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
public _Z18HasAnimGroupLoaded12AssocGroupId
public loc_45b147
.text segment byte public use32 'CODE'
_Z18HasAnimGroupLoaded12AssocGroupId:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [eax + eax*4]
mov eax, dword ptr [ecx + eax*4]
test eax, eax
jne short loc_45b147
xor al, al
ret
loc_45b147:
mov al, byte ptr [eax + 010h]
ret
db 090h,090h,090h,090h,090h
.text ends
end
