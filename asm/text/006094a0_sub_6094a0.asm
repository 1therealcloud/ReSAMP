.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
public sub_6094a0
public loc_6094f9
public loc_609510
public loc_609516
.text segment byte public use32 'CODE'
sub_6094a0:
push esi
mov esi, dword ptr [esp + 8]
imul esi, esi, 0190h
mov eax, dword ptr [esi + _ZN6CWorld7PlayersE]
test eax, eax
lea esi, [esi + _ZN6CWorld7PlayersE]
je short loc_609516
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_6094f9
cmp dword ptr [ecx + 0460h], eax
jne short loc_6094f9
mov dl, byte ptr [ecx + 036h]
and dl, 7
or dl, 018h
mov byte ptr [ecx + 036h], dl
mov ecx, dword ptr [eax + 058Ch]
mov dword ptr [ecx + 049Ch], 0
mov edx, dword ptr [eax + 058Ch]
mov dword ptr [edx + 04A0h], 03DCCCCCDh
loc_6094f9:
mov eax, dword ptr [esi]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
test ecx, ecx
je short loc_609510
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_609510:
mov dword ptr [esi], 0
loc_609516:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
