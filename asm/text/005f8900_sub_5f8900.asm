.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern CTask_86E518__constructor:near
extern CTask_86E778__constructor:near
extern CTask_86E778__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f8900:near
extern sub_5f7540:near
extern unk_c17900:byte
public sub_5f8900
public loc_5f8990
public loc_5f89a7
public loc_5f89c0
public loc_5f89d4
public loc_5f89f1
public loc_5f8a60
public loc_5f8a66
public loc_5f8aa0
public loc_5f8abe
public loc_5f8ac3
public loc_5f8b06
public loc_5f8b08
public loc_5f8b45
public loc_5f8b47
public loc_5f8bcc
public loc_5f8be0
public loc_5f8be6
public loc_5f8c20
public loc_5f8c3e
public loc_5f8c43
public loc_5f8c87
public loc_5f8c96
public loc_5f8ceb
public loc_5f8d0d
public loc_5f8d7f
public loc_5f8d81
public loc_5f8da1
public loc_5f8db0
public loc_5f8dca
public loc_5f8dd0
public loc_5f8ddf
public loc_5f8e2b
public loc_5f8e47
public loc_5f8e58
public loc_5f8e8a
public loc_5f8ee0
public loc_5f8eef
public loc_5f8f39
public loc_5f8f55
public loc_5f8f95
public loc_5f900c
public loc_5f900e
public loc_5f9030
public loc_5f903f
public loc_5f9059
public loc_5f907f
public loc_5f9081
.text segment byte public use32 'CODE'
sub_5f8900:
push -1
push offset _eh_handler_5f8900
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0118h
mov eax, dword ptr [esp + 0128h]
movsx edx, word ptr [eax + 0Eh]
push ebx
push ebp
mov ebp, dword ptr [esp + 0134h]
lea ecx, [ebp + 030h]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [ecx + 029Ch]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [ebp + 028h]
xor ebx, ebx
cmp ecx, ebx
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 028h], ecx
je near ptr loc_5f9081
mov eax, dword ptr [eax + 014h]
cmp eax, ebx
mov dword ptr [esp + 0Ch], eax
je near ptr loc_5f9081
movzx edx, byte ptr [eax + 0488h]
push esi
push edi
mov dword ptr [esp + 04Ch], edx
xor edx, edx
mov ecx, 7
xor eax, eax
lea edi, [esp + 0CCh]
rep stosd
lea ecx, [ebp + 0Ch]
mov esi, 7
jmp short loc_5f8990
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f8990:
mov eax, dword ptr [ecx]
cmp eax, ebx
je short loc_5f89a7
cmp byte ptr [eax + 0484h], 2
jne short loc_5f89a7
mov dword ptr [esp + edx*4 + 0CCh], eax
inc edx
loc_5f89a7:
add ecx, 4
dec esi
jne short loc_5f8990
lea edx, [esp + edx*4 + 0CCh]
lea ecx, [ebp + 0Ch]
mov esi, 7
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f89c0:
mov eax, dword ptr [ecx]
cmp eax, ebx
je short loc_5f89d4
cmp byte ptr [eax + 0484h], 2
je short loc_5f89d4
mov dword ptr [edx], eax
add edx, 4
loc_5f89d4:
add ecx, 4
dec esi
jne short loc_5f89c0
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 013Ch]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 01Ch], ebx
mov ebx, dword ptr [esp + 030h]
loc_5f89f1:
mov eax, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + eax*4 + 0CCh]
inc eax
test ebp, ebp
mov dword ptr [esp + 01Ch], eax
je near ptr loc_5f8f95
mov eax, dword ptr [esp + 018h]
cmp eax, dword ptr [esp + 04Ch]
jge near ptr loc_5f8e8a
cmp dword ptr [esp + 048h], 05E9h
jne near ptr loc_5f8bcc
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jl near ptr loc_5f8bcc
cmp eax, 040h
jge near ptr loc_5f8bcc
shl eax, 6
mov ecx, dword ptr [eax + unk_c17900]
test ecx, ecx
je near ptr loc_5f8bcc
mov byte ptr [esp + 028h], 0
xor edx, edx
lea eax, [esi + 0Ch]
mov ecx, 7
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f8a60:
cmp dword ptr [eax], 0
je short loc_5f8a66
inc edx
loc_5f8a66:
add eax, 4
dec ecx
jne short loc_5f8a60
cmp edx, 1
jne short loc_5f8ac3
cmp dword ptr [edi + 0590h], 9
je short loc_5f8ac3
cmp dword ptr [edi + 0594h], 2
je short loc_5f8ac3
mov byte ptr [esp + 028h], dl
mov edx, dword ptr [edi + 0464h]
test edx, edx
je short loc_5f8ac3
cmp edx, ebp
je short loc_5f8ac3
xor eax, eax
lea ecx, [esi + 0Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f8aa0:
cmp dword ptr [ecx], edx
je short loc_5f8abe
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5f8aa0
cmp dword ptr [esi + 028h], edx
je short loc_5f8abe
test dword ptr [edx + 046Ch], 020000000h
je short loc_5f8ac3
loc_5f8abe:
mov byte ptr [esp + 028h], 0
loc_5f8ac3:
lea ecx, [esp + 0E8h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 024h
mov dword ptr [esp + 0134h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov byte ptr [esp + 0130h], 1
je short loc_5f8b06
mov ecx, dword ptr [esp + 028h]
push 6
push ecx
push ebx
push edi
mov ecx, eax
call near ptr CTask_86E778__constructor
jmp short loc_5f8b08
loc_5f8b06:
xor eax, eax
loc_5f8b08:
push eax
lea ecx, [esp + 0ECh]
mov byte ptr [esp + 0134h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov byte ptr [esp + 0130h], 2
je short loc_5f8b45
mov edx, dword ptr [esp + 02Ch]
push edx
mov ecx, eax
call near ptr CTask_86E518__constructor
jmp short loc_5f8b47
loc_5f8b45:
xor eax, eax
loc_5f8b47:
push eax
lea ecx, [esp + 0ECh]
mov byte ptr [esp + 0134h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 050h]
call near ptr _ZN11CTaskSimpleC2Ev
mov ebx, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 050h], ebx
mov ecx, dword ptr [esp + 010h]
push 0
push -1
lea eax, [ecx + 0Ch]
push eax
lea edx, [esp + 0F4h]
push edx
push ebp
mov byte ptr [esp + 0144h], 3
call near ptr sub_5f7540
lea ecx, [esp + 050h]
mov byte ptr [esp + 0130h], 0
mov dword ptr [esp + 050h], ebx
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 0E8h]
mov dword ptr [esp + 0130h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov eax, dword ptr [esp + 018h]
inc eax
mov ebx, ebp
mov dword ptr [esp + 018h], eax
jmp near ptr loc_5f8f95
loc_5f8bcc:
mov byte ptr [esp + 020h], 0
xor edx, edx
lea eax, [esi + 0Ch]
mov ecx, 7
jmp short loc_5f8be0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f8be0:
cmp dword ptr [eax], 0
je short loc_5f8be6
inc edx
loc_5f8be6:
add eax, 4
dec ecx
jne short loc_5f8be0
cmp edx, 1
jne short loc_5f8c43
cmp dword ptr [edi + 0590h], 9
je short loc_5f8c43
cmp dword ptr [edi + 0594h], 2
je short loc_5f8c43
mov byte ptr [esp + 020h], dl
mov edx, dword ptr [edi + 0464h]
test edx, edx
je short loc_5f8c43
cmp edx, ebp
je short loc_5f8c43
xor eax, eax
lea ecx, [esi + 0Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f8c20:
cmp dword ptr [ecx], edx
je short loc_5f8c3e
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5f8c20
cmp dword ptr [esi + 028h], edx
je short loc_5f8c3e
test dword ptr [edx + 046Ch], 020000000h
je short loc_5f8c43
loc_5f8c3e:
mov byte ptr [esp + 020h], 0
loc_5f8c43:
mov eax, dword ptr [esp + 020h]
push 6
push eax
push ebx
push edi
lea ecx, [esp + 0B8h]
call near ptr CTask_86E778__constructor
lea ecx, [esp + 058h]
mov dword ptr [esp + 0130h], 4
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 058h], offset _ZTV15CTaskSimpleNone
mov edx, dword ptr [esp + 010h]
add edx, 0Ch
mov byte ptr [esp + 0130h], 5
xor eax, eax
mov ecx, edx
loc_5f8c87:
cmp dword ptr [ecx], ebp
je short loc_5f8c96
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f8c87
jmp short loc_5f8d0d
loc_5f8c96:
lea ecx, [eax + eax*4]
lea esi, [edx + ecx*4]
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_5f8ceb
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov edi, eax
mov eax, dword ptr [esp + 0A8h]
lea ecx, [esp + 0A8h]
call dword ptr [eax + 010h]
cmp edi, eax
je short loc_5f8ceb
mov edx, dword ptr [esp + 0A8h]
mov edi, dword ptr [esi + 4]
lea ecx, [esp + 0A8h]
call dword ptr [edx + 4]
test edi, edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
je short loc_5f8d0d
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
jmp short loc_5f8d0d
loc_5f8ceb:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5f8d0d
mov edx, dword ptr [esp + 0A8h]
lea ecx, [esp + 0A8h]
call dword ptr [edx + 4]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
loc_5f8d0d:
lea ecx, [esp + 058h]
mov byte ptr [esp + 0130h], 4
mov dword ptr [esp + 058h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
mov eax, dword ptr [ebp + 0474h]
test eax, 02000000h
jne near ptr loc_5f8e58
or eax, 02000000h
lea ecx, [esp + 068h]
mov dword ptr [ebp + 0474h], eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 060h
mov byte ptr [esp + 0134h], 6
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov byte ptr [esp + 0130h], 7
je short loc_5f8d7f
mov ecx, dword ptr [esp + 014h]
push 1
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_5f8d81
loc_5f8d7f:
xor eax, eax
loc_5f8d81:
push eax
lea ecx, [esp + 06Ch]
mov byte ptr [esp + 0134h], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov esi, dword ptr [esp + 010h]
add esi, 01ECh
xor eax, eax
mov ecx, esi
loc_5f8da1:
cmp dword ptr [ecx], ebp
je short loc_5f8db0
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f8da1
jmp short loc_5f8dca
loc_5f8db0:
lea edx, [eax + eax*4]
mov ecx, dword ptr [esi + edx*4 + 4]
test ecx, ecx
je short loc_5f8dca
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
push eax
lea ecx, [esp + 06Ch]
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_5f8dca:
xor eax, eax
mov ecx, esi
mov edi, edi
loc_5f8dd0:
cmp dword ptr [ecx], ebp
je short loc_5f8ddf
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f8dd0
jmp short loc_5f8e47
loc_5f8ddf:
lea ecx, [eax + eax*4]
mov edi, dword ptr [esi + ecx*4 + 4]
test edi, edi
lea esi, [esi + ecx*4]
je short loc_5f8e2b
mov edx, dword ptr [esp + 068h]
lea ecx, [esp + 068h]
call dword ptr [edx + 010h]
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, ebx
je short loc_5f8e2b
mov edx, dword ptr [esp + 068h]
mov edi, dword ptr [esi + 4]
lea ecx, [esp + 068h]
call dword ptr [edx + 4]
test edi, edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
je short loc_5f8e47
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
jmp short loc_5f8e47
loc_5f8e2b:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5f8e47
mov edx, dword ptr [esp + 068h]
lea ecx, [esp + 068h]
call dword ptr [edx + 4]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
loc_5f8e47:
lea ecx, [esp + 068h]
mov byte ptr [esp + 0130h], 4
call near ptr _ZN20CTaskComplexSequenceD2Ev
loc_5f8e58:
lea ecx, [esp + 0A8h]
mov dword ptr [esp + 0130h], 0FFFFFFFFh
call near ptr CTask_86E778__destructor
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 013Ch]
inc eax
mov ebx, ebp
mov dword ptr [esp + 018h], eax
jmp near ptr loc_5f8f95
loc_5f8e8a:
lea ecx, [esp + 034h]
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esp + 034h], offset ??_7CTaskComplexLeaveAnyCar@@6B@
mov dword ptr [esp + 040h], 0
mov byte ptr [esp + 044h], 1
mov byte ptr [esp + 045h], 0
lea ecx, [esp + 060h]
mov dword ptr [esp + 0130h], 8
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 060h], offset _ZTV15CTaskSimpleNone
mov edx, dword ptr [esp + 010h]
add edx, 0Ch
mov byte ptr [esp + 0130h], 9
xor eax, eax
mov ecx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f8ee0:
cmp dword ptr [ecx], ebp
je short loc_5f8eef
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f8ee0
jmp short loc_5f8f55
loc_5f8eef:
lea eax, [eax + eax*4]
mov ecx, dword ptr [edx + eax*4 + 4]
test ecx, ecx
lea esi, [edx + eax*4]
je short loc_5f8f39
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov edi, eax
mov eax, dword ptr [esp + 034h]
lea ecx, [esp + 034h]
call dword ptr [eax + 010h]
cmp edi, eax
je short loc_5f8f39
mov edx, dword ptr [esp + 034h]
mov edi, dword ptr [esi + 4]
lea ecx, [esp + 034h]
call dword ptr [edx + 4]
test edi, edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
je short loc_5f8f55
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
jmp short loc_5f8f55
loc_5f8f39:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5f8f55
mov edx, dword ptr [esp + 034h]
lea ecx, [esp + 034h]
call dword ptr [edx + 4]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0FFFFFFFFh
loc_5f8f55:
lea ecx, [esp + 060h]
mov byte ptr [esp + 0130h], 8
mov dword ptr [esp + 060h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 034h]
mov dword ptr [esp + 0130h], 0FFFFFFFFh
mov dword ptr [esp + 034h], offset ??_7CTaskComplexLeaveAnyCar@@6B@
call near ptr _ZN12CTaskComplexD2Ev
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 013Ch]
loc_5f8f95:
cmp dword ptr [esp + 01Ch], 7
jl near ptr loc_5f89f1
mov ebp, dword ptr [esp + 030h]
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_5f907f
mov eax, dword ptr [ebp + 0474h]
test eax, 02000000h
jne near ptr loc_5f907f
or eax, 02000000h
lea ecx, [esp + 068h]
mov dword ptr [ebp + 0474h], eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov ebx, 0Ah
push 060h
mov dword ptr [esp + 0134h], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov byte ptr [esp + 0130h], 0Bh
je short loc_5f900c
push 1
push 0
push edi
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_5f900e
loc_5f900c:
xor eax, eax
loc_5f900e:
push eax
lea ecx, [esp + 06Ch]
mov byte ptr [esp + 0134h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov edi, dword ptr [esp + 010h]
lea esi, [edi + 01ECh]
xor eax, eax
mov ecx, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f9030:
cmp dword ptr [ecx], ebp
je short loc_5f903f
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f9030
jmp short loc_5f9059
loc_5f903f:
lea eax, [eax + eax*4]
mov ecx, dword ptr [esi + eax*4 + 4]
test ecx, ecx
je short loc_5f9059
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
push eax
lea ecx, [esp + 06Ch]
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_5f9059:
push 0
push -1
push esi
lea eax, [esp + 074h]
push eax
push ebp
mov ecx, edi
call near ptr sub_5f7540
lea ecx, [esp + 068h]
mov dword ptr [esp + 0130h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
loc_5f907f:
pop edi
pop esi
loc_5f9081:
mov ecx, dword ptr [esp + 0120h]
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0124h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
