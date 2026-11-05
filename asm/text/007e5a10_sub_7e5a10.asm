.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strtod:near
extern aCrcError:byte
extern aDuplicateScalC:byte
extern aInvalidScalAft:byte
extern aInvalidScalDat:byte
extern aMalformedHeigh:byte
extern aMalformedWidth:byte
extern aMissingIhdr_13:byte
extern sub_7d20b0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
extern unk_859ef8:byte
public sub_7e5a10
public loc_7e5a30
public loc_7e5a80
public loc_7e5aa8
public loc_7e5ad1
public loc_7e5aee
public loc_7e5b0e
public loc_7e5b13
public loc_7e5b15
public loc_7e5b74
public loc_7e5bac
public loc_7e5bd5
public loc_7e5bf2
public loc_7e5c14
public loc_7e5c1c
public loc_7e5c1e
public loc_7e5c7b
public loc_7e5c95
public loc_7e5ca1
public loc_7e5cb7
public loc_7e5ccd
public loc_7e5cd5
public loc_7e5cd7
public loc_7e5d4a
public loc_7e5d56
public loc_7e5d76
public loc_7e5d96
public loc_7e5dd1
public loc_7e5dd9
public loc_7e5de1
public loc_7e5e13
public loc_7e5e6e
public loc_7e5e83
.text segment byte public use32 'CODE'
sub_7e5a10:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7e5a80
push offset aMissingIhdr_13
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e5a30:
mov ebx, dword ptr [esp + 02Ch]
lea eax, [ebx + 1]
push eax
push esi
call near ptr sub_7debd0
mov edi, eax
push ebx
push edi
push esi
call near ptr sub_7da850
push ebx
push edi
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 020h
test al, 020h
mov ebp, 1
je near ptr loc_7e5ccd
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne near ptr loc_7e5cd7
jmp near ptr loc_7e5cd5
loc_7e5a80:
test al, 4
je near ptr loc_7e5b74
push offset aInvalidScalAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 034h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 028h], eax
jbe short loc_7e5ad1
loc_7e5aa8:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 040h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e5aa8
loc_7e5ad1:
test edi, edi
je short loc_7e5aee
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5aee:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e5b0e
and eax, 0300h
cmp eax, 0300h
jne short loc_7e5b15
jmp short loc_7e5b13
loc_7e5b0e:
test ah, 8
je short loc_7e5b15
loc_7e5b13:
xor edi, edi
loc_7e5b15:
lea ecx, [esp + 010h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e5e83
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 011h]
mov ecx, dword ptr [esp + 012h]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 013h]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
shl edx, 8
add edx, eax
xor eax, eax
cmp edx, edi
setne al
jmp near ptr loc_7e5c7b
loc_7e5b74:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7e5a30
mov ecx, dword ptr [eax + 8]
test ch, 040h
je near ptr loc_7e5a30
push offset aDuplicateScalC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 034h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 028h], eax
jbe short loc_7e5bd5
loc_7e5bac:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 040h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e5bac
loc_7e5bd5:
test edi, edi
je short loc_7e5bf2
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5bf2:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e5c14
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e5c1e
jmp short loc_7e5c1c
loc_7e5c14:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e5c1e
loc_7e5c1c:
xor edi, edi
loc_7e5c1e:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e5e83
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 011h]
mov edx, dword ptr [esp + 012h]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
mov edi, dword ptr [esi + 0110h]
add eax, ecx
mov ecx, dword ptr [esp + 013h]
shl eax, 8
and edx, 0FFh
and ecx, 0FFh
add eax, edx
xor edx, edx
shl eax, 8
add eax, ecx
cmp eax, edi
setne dl
mov eax, edx
loc_7e5c7b:
test eax, eax
je near ptr loc_7e5e83
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e5c95
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e5ca1
loc_7e5c95:
test al, al
jne short loc_7e5cb7
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e5cb7
loc_7e5ca1:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5cb7:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5ccd:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e5cd7
loc_7e5cd5:
xor ebp, ebp
loc_7e5cd7:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test ebp, ebp
je near ptr loc_7e5d96
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 011h]
mov edx, dword ptr [esp + 012h]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
mov ebp, dword ptr [esi + 0110h]
add eax, ecx
mov ecx, dword ptr [esp + 013h]
shl eax, 8
and edx, 0FFh
and ecx, 0FFh
add eax, edx
xor edx, edx
shl eax, 8
add eax, ecx
cmp eax, ebp
setne dl
mov eax, edx
test eax, eax
je short loc_7e5d96
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e5d4a
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e5d56
loc_7e5d4a:
test al, al
jne short loc_7e5d76
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e5d76
loc_7e5d56:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5d76:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5d96:
lea eax, [esp + 024h]
lea ebp, [edi + ebx*1]
lea ecx, [edi + 1]
push eax
push ecx
mov byte ptr [ebp], 0
call near ptr _strtod
mov edx, dword ptr [esp + 02Ch]
add esp, 8
fstp qword ptr [esp + 018h]
cmp byte ptr [edx], 0
je short loc_7e5dd1
push offset aMalformedWidth
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5dd1:
mov al, byte ptr [edi]
mov ebx, edi
test al, al
je short loc_7e5de1
loc_7e5dd9:
mov al, byte ptr [ebx + 1]
inc ebx
test al, al
jne short loc_7e5dd9
loc_7e5de1:
lea eax, [esp + 024h]
inc ebx
push eax
push ebx
call near ptr _strtod
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
fstp qword ptr [esp + 010h]
cmp byte ptr [ecx], 0
je short loc_7e5e13
push offset aMalformedHeigh
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5e13:
cmp ebp, ebx
jb short loc_7e5e6e
fld qword ptr [esp + 018h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jnp short loc_7e5e6e
fld qword ptr [esp + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jnp short loc_7e5e6e
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
movsx eax, byte ptr [edi]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ecx
push esi
call near ptr sub_7d20b0
push edi
push esi
call near ptr sub_7dec70
add esp, 024h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e5e6e:
push offset aInvalidScalDat
push esi
call near ptr sub_7d3510
push edi
push esi
call near ptr sub_7dec70
add esp, 010h
loc_7e5e83:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
