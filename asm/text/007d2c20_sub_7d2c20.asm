.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAttemptedToSet:byte
extern aTheSameStructu:byte
extern sub_7d3510:near
public sub_7d2c20
public loc_7d2c64
.text segment byte public use32 'CODE'
sub_7d2c20:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [esi + 054h], eax
mov eax, dword ptr [esi + 050h]
test eax, eax
mov dword ptr [esi + 04Ch], ecx
mov dword ptr [esi + 014Ch], edx
je short loc_7d2c64
push offset aAttemptedToSet
push esi
mov dword ptr [esi + 050h], 0
call near ptr sub_7d3510
push offset aTheSameStructu
push esi
call near ptr sub_7d3510
add esp, 010h
loc_7d2c64:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
