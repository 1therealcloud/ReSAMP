.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern sub_4185c0:near
extern unk_c102a0:byte
public sub_616a40
public loc_616a52
public loc_616a55
public loc_616adb
public loc_616b26
public loc_616b2b
.text segment byte public use32 'CODE'
sub_616a40:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_616a52
add eax, 030h
jmp short loc_616a55
loc_616a52:
lea eax, [edi + 4]
loc_616a55:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 1
push 0
push 0
push 03E800000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
mov esi, eax
add esp, 02Ch
test esi, esi
je near ptr loc_616b2b
mov eax, dword ptr [esi + 0594h]
test eax, eax
je short loc_616adb
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
movsx edx, word ptr [edi + 022h]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edx + 014h]
mov edi, dword ptr [edi + 014h]
push 0
push 0
push 0
push offset unk_c102a0
push eax
push ecx
push edx
push edi
call near ptr sub_4185c0
add esp, 020h
neg eax
sbb eax, eax
and eax, esi
pop edi
pop esi
ret
loc_616adb:
test byte ptr [esi + 0429h], 4
je short loc_616b26
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edx + 014h]
mov edi, dword ptr [edi + 014h]
push 0
push 0
push 0
push offset unk_c102a0
push eax
push ecx
push edx
push edi
call near ptr sub_4185c0
add esp, 020h
neg eax
sbb eax, eax
and eax, esi
pop edi
pop esi
ret
loc_616b26:
mov eax, esi
pop edi
pop esi
ret
loc_616b2b:
pop edi
xor eax, eax
pop esi
ret
.text ends
end
