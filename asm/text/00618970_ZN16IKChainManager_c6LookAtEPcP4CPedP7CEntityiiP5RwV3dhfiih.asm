.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E358__constructor:near
extern CTask_86E37C__constructor:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_618970:near
extern dummy_633940:near
extern sub_6188b0:near
extern sub_634050:near
extern unk_c1542c:byte
public _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
public loc_6189b7
public loc_6189ec
public loc_6189ee
public loc_618a19
public loc_618a47
public loc_618a4f
public loc_618a80
public loc_618ac2
public loc_618ad7
public loc_618b33
public loc_618b35
public loc_618b47
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:
push -1
push offset _eh_handler_618970
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
mov al, byte ptr [esp + 048h]
test al, al
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 034h]
mov dword ptr [esp + 010h], ecx
jne short loc_6189b7
push edi
call near ptr sub_6188b0
test al, al
je near ptr loc_618b47
mov al, byte ptr ds:[unk_c1542c]
test al, al
jne near ptr loc_618b47
loc_6189b7:
mov eax, dword ptr [edi + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
test esi, esi
jne short loc_618a19
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 058h], eax
test eax, eax
mov dword ptr [esp + 028h], esi
je short loc_6189ec
mov ecx, eax
call near ptr CTask_86E358__constructor
jmp short loc_6189ee
loc_6189ec:
xor eax, eax
loc_6189ee:
mov ecx, dword ptr [edi + 047Ch]
push 5
push eax
add ecx, 4
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov eax, dword ptr [edi + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
loc_618a19:
mov eax, dword ptr [esp + 044h]
test eax, eax
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
je short loc_618a47
mov ebx, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
jmp short loc_618a4f
loc_618a47:
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 014h]
loc_618a4f:
push 0
mov ecx, esi
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_618ad7
movsx edx, byte ptr [eax + 059h]
mov ecx, dword ptr [esp + 054h]
cmp ecx, edx
jl near ptr loc_618b47
mov dl, byte ptr [esp + 048h]
test dl, dl
mov dl, byte ptr [eax + 058h]
je short loc_618ac2
test dl, dl
jne short loc_618a80
mov byte ptr [esp + 048h], 0
loc_618a80:
mov edx, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 050h]
push edx
push ecx
mov ecx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 058h]
push edx
mov edx, dword ptr [esp + 058h]
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
push edi
push ecx
mov ecx, eax
call near ptr sub_634050
jmp near ptr loc_618b47
loc_618ac2:
test dl, dl
je short loc_618a80
mov ecx, dword ptr [esp + 010h]
push 0FAh
push edi
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
jmp short loc_618b47
loc_618ad7:
push 05Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 058h], eax
test eax, eax
mov dword ptr [esp + 028h], 1
je short loc_618b33
mov edx, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 050h]
push edx
mov edx, dword ptr [esp + 050h]
push ecx
mov ecx, dword ptr [esp + 050h]
push edx
push ecx
mov ecx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 058h]
push edx
mov edx, dword ptr [esp + 058h]
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86E37C__constructor
jmp short loc_618b35
loc_618b33:
xor eax, eax
loc_618b35:
push 0
push eax
mov ecx, esi
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr dummy_633940
loc_618b47:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 01Ch
ret 02Ch
db 090h,090h,090h,090h
.text ends
end
