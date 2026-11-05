.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN5CDoor4OpenEf:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6a35a0:near
public _ZN11CAutomobile7FixDoorEi6eDoors
public loc_6a365d
public loc_6a365e
.text segment byte public use32 'CODE'
_ZN11CAutomobile7FixDoorEi6eDoors:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6a35a0
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 1
jne near ptr loc_6a365e
push edi
mov edi, dword ptr [esp + 064h]
lea ecx, [edi + edi*2 + 0B7h]
push 0
lea ecx, [esi + ecx*8]
call near ptr _ZN5CDoor4OpenEf
push 0
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov edi, dword ptr [esp + 060h]
mov eax, dword ptr [esi + edi*4 + 0648h]
test eax, eax
je short loc_6a365d
push 1
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
mov edx, dword ptr [esi + edi*4 + 0648h]
push 0
add edx, 010h
push edx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
push eax
push ecx
push edx
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 8]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6a365d:
pop edi
loc_6a365e:
mov ecx, dword ptr [esp + 04Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 8
.text ends
end
