.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F964__constructor:near
extern CTask_8700A8__constructor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65f590:near
extern unk_86fca8:byte
public CTaskComplexTrackEntity__m20
public loc_65f640
public loc_65f66d
public loc_65f670
public loc_65f6a4
public loc_65f6e3
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__m20:
push -1
push offset _eh_handler_65f590
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je near ptr loc_65f6e3
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je near ptr loc_65f6a4
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne near ptr loc_65f6a4
fld dword ptr [esi + 024h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esi + 050h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_65f640
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_65f6e3
push 0
push 03E800000h
sub esp, 0Ch
lea ecx, [esi + 044h]
mov edi, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 03Ch]
push edx
mov ecx, eax
call near ptr CTask_86F964__constructor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_65f640:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je near ptr loc_65f6e3
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_65f66d
add edx, 030h
jmp short loc_65f670
loc_65f66d:
lea edx, [esi + 4]
loc_65f670:
mov ecx, dword ptr ds:[unk_86fca8]
push 1
push -1
push 0
push ecx
push 03E4CCCCDh
push 03F000000h
push edx
push 6
mov ecx, eax
call near ptr CTask_8700A8__constructor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_65f6a4:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je short loc_65f6e3
push 041000000h
push 0
push 0
push 032h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_65f6e3:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
