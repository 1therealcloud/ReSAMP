.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern unk_ba8710:byte
public _ZN6CRadar4SaveEv
public loc_5d5874
public loc_5d58bb
public loc_5d58db
public loc_5d58f3
public loc_5d58fb
.text segment byte public use32 'CODE'
_ZN6CRadar4SaveEv:
sub esp, 8
push ebx
push ebp
push esi
push edi
mov esi, offset unk_ba8710
mov dword ptr [esp + 014h], 0AFh
loc_5d5874:
mov edi, dword ptr [esi]
test edi, edi
mov dword ptr [esp + 010h], 0
je short loc_5d58bb
mov ebp, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov eax, dword ptr [ebp]
mov ecx, edi
sub ecx, eax
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
test edx, edx
jl short loc_5d58bb
cmp edx, dword ptr [ebp + 8]
jge short loc_5d58bb
mov ecx, dword ptr [ebp + 4]
cmp byte ptr [edx + ecx*1], 0
js short loc_5d58bb
inc edx
mov dword ptr [esp + 010h], edi
mov dword ptr [esi], edx
loc_5d58bb:
mov al, byte ptr [esi + 6]
shr al, 2
and al, 0Fh
xor bl, bl
cmp al, 4
je short loc_5d58db
cmp al, 5
je short loc_5d58db
mov al, byte ptr [esi + 5]
test al, 2
je short loc_5d58db
and al, 0FDh
mov byte ptr [esi + 5], al
mov bl, 1
loc_5d58db:
lea edx, [esi - 020h]
push 028h
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_5d58f3
mov dword ptr [esi], eax
loc_5d58f3:
test bl, bl
je short loc_5d58fb
or byte ptr [esi + 5], 2
loc_5d58fb:
mov eax, dword ptr [esp + 014h]
add esi, 028h
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_5d5874
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
