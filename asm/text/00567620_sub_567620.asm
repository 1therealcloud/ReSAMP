.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern __ftol2:near
extern _floor:near
extern _sub_564420:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_b7cd7c:byte
public _sub_567620
public loc_567637
public loc_567645
public loc_5676d0
public loc_5676e4
.text segment byte public use32 'CODE'
_sub_567620:
sub esp, 02Ch
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_567637
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_567645
loc_567637:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_567645:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
fld dword ptr [edi]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr ds:[unk_b7cd7c], 0
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 018h], ecx
xor ecx, ecx
mov ebp, ebx
and ebp, 0Fh
mov esi, eax
and esi, 0Fh
test ebx, ebx
setle cl
mov dword ptr [esp + 014h], edx
dec ecx
and ecx, ebx
cmp ecx, 077h
mov dword ptr [esp + 040h], ecx
jl short loc_5676d0
mov dword ptr [esp + 040h], 077h
loc_5676d0:
xor ebx, ebx
test eax, eax
setle bl
dec ebx
and ebx, eax
cmp ebx, 077h
jl short loc_5676e4
mov ebx, 077h
loc_5676e4:
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [esp + 05Ch]
push eax
mov eax, dword ptr [esp + 05Ch]
push ecx
mov ecx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [esp + 05Ch]
push eax
mov eax, dword ptr [esp + 05Ch]
push ecx
push edx
push eax
lea ecx, [esp + 030h]
push ecx
push edi
lea ecx, [esp + 044h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebx, ebx, 078h
shl esi, 4
add esi, ebp
lea edx, [esi + esi*2]
mov esi, dword ptr [esp + 060h]
push eax
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebx, esi
push eax
lea ecx, [ebx*8 + _ZN6CWorld11ms_aSectorsE]
push ecx
call near ptr _sub_564420
add esp, 02Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h
.text ends
end
