.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_858c54:byte
public _ZN8CIdleCam15SetTargetPlayerEv
public loc_50a29c
public loc_50a2bb
public loc_50a305
public loc_50a31a
public loc_50a326
public loc_50a336
.text segment byte public use32 'CODE'
_ZN8CIdleCam15SetTargetPlayerEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 010h
test eax, eax
push esi
push edi
mov esi, ecx
jge short loc_50a29c
fadd dword ptr ds:[unk_858c54]
loc_50a29c:
mov ecx, dword ptr [esi]
fstp dword ptr [esp + 8]
test ecx, ecx
je short loc_50a2bb
lea edx, [esi + 018h]
mov edi, dword ptr [edx]
lea eax, [esi + 4]
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], edi
jmp short loc_50a305
loc_50a2bb:
mov eax, dword ptr [esi + 098h]
fld dword ptr [eax + 019Ch]
fadd dword ptr [eax + 0190h]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [eax + 01A0h]
fadd dword ptr [eax + 0194h]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 01A4h]
fadd dword ptr [eax + 0198h]
lea eax, [esi + 4]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 014h]
loc_50a305:
mov edi, dword ptr [esp + 01Ch]
test edi, edi
mov dword ptr [eax + 8], edx
je short loc_50a326
test ecx, ecx
je short loc_50a31a
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50a31a:
push esi
mov ecx, edi
mov dword ptr [esi], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp short loc_50a336
loc_50a326:
test ecx, ecx
je short loc_50a336
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_50a336:
mov eax, dword ptr [esp + 8]
mov ecx, eax
pop edi
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 034h], ecx
mov dword ptr [esi + 054h], 0
mov byte ptr [esi + 079h], 0
pop esi
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
