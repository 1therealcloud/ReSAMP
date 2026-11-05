.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a94d68:byte
public sub_493420
public loc_49346a
public loc_493477
.text segment byte public use32 'CODE'
sub_493420:
mov eax, dword ptr [esp + 4]
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
xor edx, edx
add esp, 8
cmp eax, edx
jl short loc_493477
mov ecx, dword ptr [esp + 0Ch]
imul eax, eax, 07Ch
add eax, offset unk_a94d68
mov byte ptr [eax + 3], 083h
mov dword ptr [eax + 028h], edx
mov dword ptr [eax + 02Ch], edx
mov dword ptr [eax + 030h], edx
push esi
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 038h], edx
mov dword ptr [eax + 03Ch], edx
lea esi, [eax + 048h]
mov dword ptr [eax + 040h], ecx
mov ecx, dword ptr [esi]
cmp ecx, edx
je short loc_49346a
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49346a:
mov ecx, dword ptr [esp + 0Ch]
push esi
mov dword ptr [esi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop esi
loc_493477:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
