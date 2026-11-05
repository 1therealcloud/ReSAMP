.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:near
extern ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z:near
extern aC_ZzD:byte
extern sprintf:near
extern sub_7b3f4b:near
public sub_7aac0d
public loc_7aac2c
public loc_7aac7e
public loc_7aac80
.text segment byte public use32 'CODE'
sub_7aac0d:
push ebp
mov ebp, esp
sub esp, 020h
push ebx
mov ebx, ecx
cmp dword ptr [ebx + 0ECh], 0
jne short loc_7aac2c
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_7b3f4b
jmp short loc_7aac80
loc_7aac2c:
push esi
push edi
push dword ptr [ebp + 8]
lea eax, [ebp - 020h]
push offset aC_ZzD
push eax
call near ptr sprintf
add esp, 0Ch
xor edi, edi
inc edi
push edi
push dword ptr [ebp + 8]
lea eax, [ebp - 020h]
lea esi, [ebx + 010Ch]
push eax
mov ecx, esi
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
test eax, eax
jl short loc_7aac7e
lea eax, [ebp - 020h]
push eax
mov ecx, esi
call near ptr ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
mov esi, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 0Ch], edi
lea edi, [eax + 010h]
movsd
movsd
movsd
movsd
inc dword ptr [ebx + 014Ch]
xor eax, eax
loc_7aac7e:
pop edi
pop esi
loc_7aac80:
pop ebx
leave
ret 8
.text ends
end
