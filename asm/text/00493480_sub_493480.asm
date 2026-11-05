.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a94d68:byte
public sub_493480
public loc_4934e1
public loc_4934e8
.text segment byte public use32 'CODE'
sub_493480:
mov eax, dword ptr [esp + 4]
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
test eax, eax
jl short loc_4934e8
mov ecx, dword ptr [esp + 8]
imul eax, eax, 07Ch
mov edx, dword ptr [esp + 0Ch]
add eax, offset unk_a94d68
mov dword ptr [eax + 028h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 030h], ecx
push esi
mov dword ptr [eax + 034h], 0
mov dword ptr [eax + 038h], 0
mov dword ptr [eax + 03Ch], 0
mov ecx, dword ptr [eax + 048h]
test ecx, ecx
lea esi, [eax + 048h]
mov byte ptr [eax + 3], 084h
mov dword ptr [eax + 040h], edx
je short loc_4934e1
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4934e1:
mov dword ptr [esi], 0
pop esi
loc_4934e8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
