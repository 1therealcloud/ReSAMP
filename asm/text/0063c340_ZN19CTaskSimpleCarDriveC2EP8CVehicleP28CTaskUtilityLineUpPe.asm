.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV19CTaskSimpleCarDrive:byte
extern _Znwj:near
extern _eh_handler_63c340:near
public _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
public loc_63c3c1
public loc_63c40f
public loc_63c411
public loc_63c414
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:
push -1
push offset _eh_handler_63c340
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 02Ch]
mov cl, byte ptr [esp + 034h]
xor ebx, ebx
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset _ZTV19CTaskSimpleCarDrive
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 01Ch], bl
mov byte ptr [esi + 01Dh], bl
lea edi, [esi + 8]
and cl, 1
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov byte ptr [esi + 058h], bl
mov byte ptr [esi + 059h], bl
mov dl, byte ptr [esi + 05Ch]
or cl, 2
shl cl, 2
and dl, 0CBh
or cl, dl
mov byte ptr [esi + 05Ch], cl
mov ecx, dword ptr [edi]
cmp ecx, ebx
mov dword ptr [esp + 024h], ebx
je short loc_63c3c1
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63c3c1:
mov edi, dword ptr [esp + 030h]
cmp edi, ebx
je short loc_63c414
push 01Ch
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov byte ptr [esp + 024h], 1
je short loc_63c40f
mov edx, dword ptr [edi + 018h]
mov edi, dword ptr [edi + 014h]
push edx
push edi
push ebx
lea ecx, [esp + 01Ch]
push ecx
mov ecx, eax
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
jmp short loc_63c411
loc_63c40f:
xor eax, eax
loc_63c411:
mov dword ptr [esi + 010h], eax
loc_63c414:
mov al, byte ptr [esi + 05Ch]
mov ecx, dword ptr [esp + 01Ch]
and al, 0FCh
mov byte ptr [esi + 05Ch], al
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 03Ch], ebx
mov dword ptr [esi + 040h], ebx
pop edi
mov dword ptr [esi + 020h], 0FFFFFFFFh
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
