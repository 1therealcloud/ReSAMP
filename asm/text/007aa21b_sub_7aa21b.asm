.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:near
extern _ZdlPv:near
extern _Znwj:near
extern __snprintf:near
extern aN_S:byte
extern aV_SD:byte
extern sprintf:near
extern sub_7affb1:near
extern sub_7b25ab:near
extern sub_7b3be1:near
extern unk_8dd090:byte
public sub_7aa21b
public loc_7aa2be
public loc_7aa2e2
public loc_7aa31c
public loc_7aa322
public loc_7aa335
public loc_7aa348
public loc_7aa34c
public loc_7aa355
public loc_7aa3a7
public loc_7aa3c7
public loc_7aa3d5
public loc_7aa3da
public loc_7aa3e8
public loc_7aa408
public loc_7aa476
public loc_7aa478
public loc_7aa47c
public loc_7aa488
public loc_7aa494
public loc_7aa4a0
public loc_7aa4ac
public loc_7aa4b8
public loc_7aa4c4
public loc_7aa4d0
public loc_7aa4df
public loc_7aa4e4
public loc_7aa4eb
public loc_7aa4f7
public loc_7aa503
public loc_7aa50f
public loc_7aa51b
public loc_7aa523
.text segment byte public use32 'CODE'
sub_7aa21b:
push ebp
mov ebp, esp
sub esp, 030h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov edi, dword ptr [ebx + 050h]
mov esi, ecx
movzx ecx, word ptr [ebx + 052h]
mov eax, edi
mov edx, 0FFFFh
and eax, edx
cmp dword ptr [esi + 0ECh], 0
je near ptr loc_7aa335
cmp edi, -1
db 0Fh,084h,029h,02h,00h,00h ; je 0x7aa478
cmp eax, edx
je near ptr loc_7aa322
push ecx
push dword ptr [eax*4 + unk_8dd090]
lea eax, [ebp - 030h]
push offset aV_SD
push 020h
push eax
call near ptr __snprintf
and byte ptr [ebp - 011h], 0
add esp, 014h
push 1
push dword ptr [ebx + 8]
lea eax, [ebp - 030h]
lea ecx, [esi + 012Ch]
push eax
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
test eax, eax
db 0Fh,08Ch,052h,02h,00h,00h ; jl 0x7aa4e4
inc dword ptr [esi + 0148h]
test byte ptr [esi + 034h], 1
je near ptr loc_7aa322
mov eax, dword ptr [ebx + 044h]
test eax, eax
je short loc_7aa322
cmp dword ptr [eax + 4], 5
jne short loc_7aa322
mov edi, dword ptr [eax + 014h]
cmp dword ptr [edi + 4], 2
jne short loc_7aa322
mov eax, dword ptr [edi + 018h]
lea edx, [eax + 1]
loc_7aa2be:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_7aa2be
sub eax, edx
add eax, 3
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp + 8], eax
jne short loc_7aa2e2
mov eax, 08007000Eh
db 0E9h,02h,02h,00h,00h ; jmp 0x7aa4e4
loc_7aa2e2:
push dword ptr [edi + 018h]
push offset aN_S
push eax
call near ptr sprintf
add esp, 0Ch
push 1
push dword ptr [ebx + 8]
lea ecx, [esi + 012Ch]
push dword ptr [ebp + 8]
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
push dword ptr [ebp + 8]
mov edi, eax
call near ptr _ZdlPv
test edi, edi
pop ecx
jge short loc_7aa31c
mov eax, edi
db 0E9h,0C8h,01h,00h,00h ; jmp 0x7aa4e4
loc_7aa31c:
inc dword ptr [esi + 0148h]
loc_7aa322:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
db 0Fh,084h,04Bh,01h,00h,00h ; je 0x7aa478
mov ecx, dword ptr [ebx + 050h]
db 0E9h,041h,01h,00h,00h ; jmp 0x7aa476
loc_7aa335:
push 0Dh
dec eax
pop edx
cmp eax, edx
db 0Fh,087h,09Eh,01h,00h,00h ; ja 0x7aa4df
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7aa523]
dd offset loc_7aa523
loc_7aa348:
and dword ptr [ebp + 8], 0
loc_7aa34c:
cmp ecx, 0Fh
ja near ptr loc_7aa4df
loc_7aa355:
or ecx, 0FFFF8000h
shl ecx, 010h
or dword ptr [ebp + 8], ecx
push 01Fh
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7aa4e4
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr sub_7b25ab
test eax, eax
jl near ptr loc_7aa4e4
test byte ptr [esi + 034h], 1
je short loc_7aa408
and dword ptr [ebp - 8], 0
and dword ptr [ebp - 4], 0
or eax, 0FFFFFFFFh
cmp dword ptr [esi + 8], 0
lea edi, [ebp - 020h]
stosd
stosd
stosd
stosd
jbe short loc_7aa3d5
mov edi, dword ptr [ebx]
mov ecx, dword ptr [esi + 014h]
loc_7aa3a7:
mov eax, dword ptr [ecx]
cmp edi, dword ptr [eax]
jne short loc_7aa3c7
mov edx, dword ptr [ebx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_7aa3c7
mov edx, dword ptr [ebx + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_7aa3c7
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ebp + eax*4 - 020h], edx
loc_7aa3c7:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add ecx, 4
cmp eax, dword ptr [esi + 8]
jb short loc_7aa3a7
loc_7aa3d5:
mov edx, dword ptr [ebp - 8]
xor ecx, ecx
loc_7aa3da:
mov eax, dword ptr [ebp + ecx*4 - 020h]
cmp eax, -1
je short loc_7aa3e8
mov dword ptr [ebp + edx*4 - 020h], eax
inc edx
loc_7aa3e8:
inc ecx
cmp ecx, 4
jb short loc_7aa3da
mov eax, dword ptr [esi]
push 1
lea ecx, [ebp - 8]
push ecx
push edx
lea ecx, [ebp - 020h]
push ecx
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl near ptr loc_7aa4e4
loc_7aa408:
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
lea ecx, [ebp - 010h]
push ecx
push ebx
mov ecx, esi
call dword ptr [eax + 074h]
test eax, eax
jl near ptr loc_7aa4e4
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [esi]
mov ecx, eax
or ecx, 0FFFFFFF8h
shl ecx, 014h
and eax, 018h
or ecx, eax
mov eax, dword ptr [ebp - 010h]
shl ecx, 8
and eax, 07FFh
or ecx, eax
push 0F0000h
push ecx
mov ecx, esi
call dword ptr [edx + 054h]
test eax, eax
jl near ptr loc_7aa4e4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl near ptr loc_7aa4e4
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7aa4e4
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_7aa478
mov ecx, dword ptr [ebp + 8]
loc_7aa476:
mov dword ptr [eax], ecx
loc_7aa478:
xor eax, eax
jmp short loc_7aa4e4
loc_7aa47c:
mov dword ptr [ebp + 8], 1
jmp near ptr loc_7aa34c
loc_7aa488:
mov dword ptr [ebp + 8], 2
jmp near ptr loc_7aa34c
loc_7aa494:
mov dword ptr [ebp + 8], 3
jmp near ptr loc_7aa34c
loc_7aa4a0:
mov dword ptr [ebp + 8], 4
jmp near ptr loc_7aa34c
loc_7aa4ac:
mov dword ptr [ebp + 8], 5
jmp near ptr loc_7aa34c
loc_7aa4b8:
mov dword ptr [ebp + 8], 6
jmp near ptr loc_7aa34c
loc_7aa4c4:
mov dword ptr [ebp + 8], 7
jmp near ptr loc_7aa34c
loc_7aa4d0:
test ecx, ecx
mov dword ptr [ebp + 8], 8
je near ptr loc_7aa355
loc_7aa4df:
mov eax, 080004005h
loc_7aa4e4:
pop edi
pop esi
pop ebx
leave
ret 8
loc_7aa4eb:
mov dword ptr [ebp + 8], 9
jmp near ptr loc_7aa34c
loc_7aa4f7:
mov dword ptr [ebp + 8], 0Ah
jmp near ptr loc_7aa34c
loc_7aa503:
mov dword ptr [ebp + 8], 0Bh
jmp near ptr loc_7aa34c
loc_7aa50f:
mov dword ptr [ebp + 8], 0Ch
jmp near ptr loc_7aa34c
loc_7aa51b:
mov dword ptr [ebp + 8], edx
jmp near ptr loc_7aa34c
loc_7aa523:
dd offset loc_7aa348
dd offset loc_7aa47c
dd offset loc_7aa488
dd offset loc_7aa494
dd offset loc_7aa4a0
dd offset loc_7aa4ac
dd offset loc_7aa4b8
dd offset loc_7aa4c4
dd offset loc_7aa4d0
dd offset loc_7aa4eb
dd offset loc_7aa4f7
dd offset loc_7aa503
dd offset loc_7aa50f
dd offset loc_7aa51b
.text ends
end
