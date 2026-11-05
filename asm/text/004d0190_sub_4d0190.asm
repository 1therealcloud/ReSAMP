.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d00e0:near
public sub_4d0190
public loc_4d01bd
public loc_4d01c6
public loc_4d01de
public loc_4d01e7
public loc_4d0235
.text segment byte public use32 'CODE'
sub_4d0190:
sub esp, 020h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
mov cl, byte ptr [eax + 4]
test cl, 1
je near ptr loc_4d0235
movsx edx, word ptr [esi + 0Ah]
shr cl, 1
test cl, 1
push edi
je short loc_4d01bd
mov ecx, dword ptr [eax + 8]
shl edx, 5
add edx, ecx
mov edi, edx
jmp short loc_4d01c6
loc_4d01bd:
mov ecx, dword ptr [eax + 8]
lea edx, [edx + edx*4]
lea edi, [ecx + edx*4]
loc_4d01c6:
mov cl, byte ptr [eax + 4]
movsx edx, word ptr [esi + 8]
shr cl, 1
test cl, 1
je short loc_4d01de
mov ecx, dword ptr [eax + 8]
shl edx, 5
add edx, ecx
jmp short loc_4d01e7
loc_4d01de:
mov eax, dword ptr [eax + 8]
lea edx, [edx + edx*4]
lea edx, [eax + edx*4]
loc_4d01e7:
fld dword ptr [edx + 4]
mov ecx, dword ptr [edx]
fstp dword ptr [esp + 0Ch]
fld dword ptr [edx + 8]
lea eax, [esi + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [edx + 0Ch]
mov edx, dword ptr [edi]
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 4]
push eax
fstp dword ptr [esp + 020h]
fld dword ptr [edi + 8]
mov dword ptr [esp + 0Ch], ecx
push esi
lea ecx, [esp + 010h]
mov dword ptr [esp + 020h], edx
fstp dword ptr [esp + 028h]
fld dword ptr [edi + 0Ch]
push ecx
lea edx, [esp + 024h]
fstp dword ptr [esp + 030h]
push edx
call near ptr sub_4d00e0
add esp, 010h
pop edi
loc_4d0235:
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
