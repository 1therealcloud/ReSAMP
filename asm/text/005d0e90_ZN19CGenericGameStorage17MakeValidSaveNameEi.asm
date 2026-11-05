.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern _ZN19CGenericGameStorage16ms_ValidSaveNameE:byte
extern aSI:byte
extern a_b:byte
extern sprintf:near
extern unk_86bade:byte
public _ZN19CGenericGameStorage17MakeValidSaveNameEi
public loc_5d0ec2
public loc_5d0ed9
public loc_5d0ee0
public loc_5d0f00
public loc_5d0f20
public loc_5d0f2f
public loc_5d0f37
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage17MakeValidSaveNameEi:
sub esp, 0104h
mov eax, dword ptr [esp + 0108h]
inc eax
push eax
push offset DefaultPCSaveFileName
lea ecx, [esp + 8]
push offset aSI
push ecx
mov byte ptr [esp + 010h], 0
call near ptr sprintf
lea eax, [esp + 010h]
add esp, 010h
lea edx, [eax + 1]
loc_5d0ec2:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5d0ec2
sub eax, edx
cmp eax, 0101h
jb short loc_5d0ed9
mov byte ptr [esp + 0101h], cl
loc_5d0ed9:
push edi
lea edi, [esp + 4]
dec edi
nop
loc_5d0ee0:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_5d0ee0
mov dx, word ptr ds:[a_b]
mov al, byte ptr ds:[unk_86bade]
mov word ptr [edi], dx
mov byte ptr [edi + 2], al
xor eax, eax
pop edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d0f00:
db 08Ah,04Ch,04h,00h ; mov cl, byte ptr [esp + eax]
mov byte ptr [eax + _ZN19CGenericGameStorage16ms_ValidSaveNameE], cl
inc eax
test cl, cl
jne short loc_5d0f00
mov cl, byte ptr ds:[_ZN19CGenericGameStorage16ms_ValidSaveNameE]
test cl, cl
mov eax, offset _ZN19CGenericGameStorage16ms_ValidSaveNameE
je short loc_5d0f37
mov edi, edi
loc_5d0f20:
mov cl, byte ptr [eax]
cmp cl, 0Ah
je short loc_5d0f37
cmp cl, 03Fh
jne short loc_5d0f2f
mov byte ptr [eax], 020h
loc_5d0f2f:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_5d0f20
loc_5d0f37:
add esp, 0104h
ret
db 090h,090h
.text ends
end
