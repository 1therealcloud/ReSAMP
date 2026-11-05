.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21AddEntityToRenderListEP7CEntityf:near
extern _ZN9CRenderer26SetupBigBuildingVisibilityEP7CEntityRf:near
extern unk_858628:byte
extern unk_858a48:byte
extern unk_858c58:byte
extern unk_858cb0:byte
extern unk_863e14:byte
extern unk_b7684c:byte
extern unk_b76874:byte
public _ZN9CRenderer19ScanBigBuildingListEii
public loc_554ba5
public loc_554bd3
public loc_554bd5
public loc_554be0
public loc_554c26
public loc_554c48
public loc_554c50
public loc_554c52
.text segment byte public use32 'CODE'
_ZN9CRenderer19ScanBigBuildingListEii:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jl near ptr loc_554c52
mov eax, dword ptr [esp + 8]
test eax, eax
jl near ptr loc_554c52
cmp ecx, 01Eh
jge near ptr loc_554c52
cmp eax, 01Eh
jge near ptr loc_554c52
mov edx, eax
imul edx, edx, 01Eh
add edx, ecx
add ecx, -0Fh
mov dword ptr [esp + 4], ecx
add eax, -0Fh
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
push ebx
lea edx, [edx*4 + _ZN6CWorld15ms_aLodPtrListsE]
fmul dword ptr ds:[unk_858a48]
xor bl, bl
push edi
fadd dword ptr ds:[unk_858628]
mov edi, dword ptr [edx]
fsub dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a48]
fadd dword ptr ds:[unk_858628]
fsub dword ptr ds:[unk_b76874]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863e14]
fnstsw ax
test ah, 5
jp short loc_554ba5
fstp st(0)
fstp st(0)
jmp short loc_554bd3
loc_554ba5:
fxch st(1)
fchs
fxch st(1)
fpatan
fsub dword ptr ds:[unk_b7684c]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fabs
fcomp dword ptr ds:[unk_858cb0]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_554bd5
loc_554bd3:
mov bl, 1
loc_554bd5:
test edi, edi
je short loc_554c50
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_554be0:
mov esi, dword ptr [edi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
je short loc_554c48
lea ecx, [esp + 010h]
push ecx
push esi
mov word ptr [esi + 02Ch], ax
call near ptr _ZN9CRenderer26SetupBigBuildingVisibilityEP7CEntityRf
add esp, 8
dec eax
je short loc_554c26
sub eax, 2
jne short loc_554c48
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
test al, al
jne short loc_554c48
test bl, bl
je short loc_554c48
movsx edx, word ptr [esi + 022h]
push 0
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_554c48
loc_554c26:
fld dword ptr [esp + 010h]
push ecx
fadd dword ptr ds:[unk_858c58]
fstp dword ptr [esp]
push esi
call near ptr _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
mov eax, dword ptr [esi + 01Ch]
add esp, 8
and eax, 0FFFDFFFFh
mov dword ptr [esi + 01Ch], eax
loc_554c48:
mov edi, dword ptr [edi + 4]
test edi, edi
jne short loc_554be0
pop esi
loc_554c50:
pop edi
pop ebx
loc_554c52:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
