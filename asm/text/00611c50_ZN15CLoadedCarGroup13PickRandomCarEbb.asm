.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CTheScripts25HasCarModelBeenSuppressedEi:near
extern _ZN11CTheScripts34HasVehicleModelBeenBlockedByScriptEi:near
extern __ftol2:near
extern _rand:near
extern sub_407f80:near
extern unk_858b14:byte
public _ZN15CLoadedCarGroup13PickRandomCarEbb
public loc_611c60
public loc_611c6e
public loc_611c7c
public loc_611caf
public loc_611cc0
public loc_611ce0
public loc_611cec
public loc_611cf3
public loc_611d00
public loc_611d16
public loc_611d30
public loc_611d65
public loc_611d80
public loc_611d8f
public loc_611d92
public loc_611da1
public loc_611dde
public loc_611de8
public loc_611df5
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup13PickRandomCarEbb:
sub esp, 03Ch
push ebp
mov edx, ecx
xor ebp, ebp
mov dword ptr [esp + 8], edx
xor eax, eax
mov edi, edi
loc_611c60:
cmp word ptr [edx + eax*2], 0
jl short loc_611c6e
inc ebp
inc eax
cmp eax, 017h
jl short loc_611c60
loc_611c6e:
test ebp, ebp
jne short loc_611c7c
or eax, 0FFFFFFFFh
pop ebp
add esp, 03Ch
ret 8
loc_611c7c:
mov al, byte ptr [esp + 048h]
push ebx
xor ebx, ebx
test al, al
push esi
push edi
mov dword ptr [esp + 010h], ebx
je short loc_611cf3
mov ecx, 0Bh
mov eax, 0FFFFFFFFh
lea edi, [esp + 01Ch]
rep stosd
xor esi, esi
test ebp, ebp
stosw
jle near ptr loc_611de8
lea edi, [esp + 01Ch]
jmp short loc_611cc0
loc_611caf:
mov edx, dword ptr [esp + 014h]
jmp short loc_611cc0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_611cc0:
mov cx, word ptr [edx + esi*2]
movsx eax, cx
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, byte ptr [edx + 04Dh]
test eax, eax
jl short loc_611cec
cmp eax, 2
jle short loc_611ce0
cmp eax, 8
jne short loc_611cec
loc_611ce0:
mov word ptr [edi], cx
movsx ecx, word ptr [edx + 052h]
add ebx, ecx
add edi, 2
loc_611cec:
inc esi
cmp esi, ebp
jl short loc_611caf
jmp short loc_611d16
loc_611cf3:
xor eax, eax
test ebp, ebp
jle near ptr loc_611de8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_611d00:
movsx ecx, word ptr [edx + eax*2]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [ecx + 052h]
add ebx, ecx
inc eax
cmp eax, ebp
jl short loc_611d00
loc_611d16:
test ebx, ebx
mov dword ptr [esp + 010h], ebx
je near ptr loc_611de8
fild dword ptr [esp + 010h]
xor ebp, ebp
fstp dword ptr [esp + 018h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_611d30:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr [esp + 018h]
call near ptr __ftol2
mov bl, byte ptr [esp + 054h]
test bl, bl
mov edx, dword ptr [esp + 014h]
movsx esi, word ptr [esp + 01Ch]
jne short loc_611d65
movsx esi, word ptr [edx]
loc_611d65:
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [ecx + 052h]
cmp eax, ecx
jle short loc_611da1
lea edi, [esp + 01Ch]
sub edi, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_611d80:
sub eax, ecx
add edx, 2
test bl, bl
je short loc_611d8f
movsx esi, word ptr [edi + edx*1]
jmp short loc_611d92
loc_611d8f:
movsx esi, word ptr [edx]
loc_611d92:
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [ecx + 052h]
cmp eax, ecx
jg short loc_611d80
loc_611da1:
push esi
call near ptr _ZN11CTheScripts25HasCarModelBeenSuppressedEi
add esp, 4
test al, al
jne short loc_611dde
push esi
call near ptr _ZN11CTheScripts34HasVehicleModelBeenBlockedByScriptEi
add esp, 4
test al, al
jne short loc_611dde
push esi
call near ptr sub_407f80
add esp, 4
test al, al
jne short loc_611dde
mov al, byte ptr [esp + 050h]
test al, al
je short loc_611df5
mov edx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [edx + 8], 3
jl short loc_611df5
loc_611dde:
inc ebp
cmp ebp, 0Ah
jl near ptr loc_611d30
loc_611de8:
pop edi
pop esi
pop ebx
or eax, 0FFFFFFFFh
pop ebp
add esp, 03Ch
ret 8
loc_611df5:
pop edi
mov eax, esi
pop esi
pop ebx
pop ebp
add esp, 03Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
