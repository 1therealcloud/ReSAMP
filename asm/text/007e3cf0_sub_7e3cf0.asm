.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateIccpC:byte
extern aIgnoringNonzer:byte
extern aIgnoringTrunca:byte
extern aInvalidIccpAft:byte
extern aMalformedIccpC:byte
extern aMissingIhdrB_5:byte
extern aOutOfPlaceIccp:byte
extern aProfileSizeFie:byte
extern sub_7d2330:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7e1c90:near
public sub_7e3cf0
public loc_7e3d0d
public loc_7e3d10
public loc_7e3d60
public loc_7e3d88
public loc_7e3db1
public loc_7e3dce
public loc_7e3dee
public loc_7e3df3
public loc_7e3df5
public loc_7e3e54
public loc_7e3e68
public loc_7e3ea0
public loc_7e3ec9
public loc_7e3ee6
public loc_7e3f08
public loc_7e3f10
public loc_7e3f12
public loc_7e3f6f
public loc_7e3f89
public loc_7e3f95
public loc_7e3fab
public loc_7e3fc1
public loc_7e3fc9
public loc_7e3fcb
public loc_7e403e
public loc_7e404a
public loc_7e406a
public loc_7e408a
public loc_7e4098
public loc_7e40a0
public loc_7e40c2
public loc_7e40e0
public loc_7e412c
public loc_7e4154
public loc_7e416d
public loc_7e4175
.text segment byte public use32 'CODE'
sub_7e3cf0:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7e3d60
push offset aMissingIhdrB_5
push esi
call near ptr sub_7d34f0
loc_7e3d0d:
add esp, 8
loc_7e3d10:
mov ebp, dword ptr [esp + 024h]
lea eax, [ebp + 1]
push eax
push esi
call near ptr sub_7debd0
mov ebx, eax
push ebp
push ebx
push esi
call near ptr sub_7da850
push ebp
push ebx
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 020h
test al, 020h
mov edi, 1
je near ptr loc_7e3fc1
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne near ptr loc_7e3fcb
jmp near ptr loc_7e3fc9
loc_7e3d60:
test al, 4
je near ptr loc_7e3e54
push offset aInvalidIccpAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e3db1
loc_7e3d88:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e3d88
loc_7e3db1:
test edi, edi
je short loc_7e3dce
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
loc_7e3dce:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e3dee
and eax, 0300h
cmp eax, 0300h
jne short loc_7e3df5
jmp short loc_7e3df3
loc_7e3dee:
test ah, 8
je short loc_7e3df5
loc_7e3df3:
xor edi, edi
loc_7e3df5:
lea ecx, [esp + 010h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e416d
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
jmp near ptr loc_7e3f6f
loc_7e3e54:
test al, 2
je short loc_7e3e68
push offset aOutOfPlaceIccp
push esi
call near ptr sub_7d3510
jmp near ptr loc_7e3d0d
loc_7e3e68:
mov eax, dword ptr [esp + 020h]
test eax, eax
je near ptr loc_7e3d10
mov ecx, dword ptr [eax + 8]
test ch, 010h
je near ptr loc_7e3d10
push offset aDuplicateIccpC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e3ec9
loc_7e3ea0:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e3ea0
loc_7e3ec9:
test edi, edi
je short loc_7e3ee6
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
loc_7e3ee6:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e3f08
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e3f12
jmp short loc_7e3f10
loc_7e3f08:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e3f12
loc_7e3f10:
xor edi, edi
loc_7e3f12:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e416d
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
loc_7e3f6f:
test eax, eax
je near ptr loc_7e416d
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e3f89
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e3f95
loc_7e3f89:
test al, al
jne short loc_7e3fab
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e3fab
loc_7e3f95:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e3fab:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e3fc1:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e3fcb
loc_7e3fc9:
xor edi, edi
loc_7e3fcb:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e408a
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
test eax, eax
je short loc_7e408a
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e403e
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e404a
loc_7e403e:
test al, al
jne short loc_7e406a
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e406a
loc_7e404a:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
push ebx
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e406a:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
push ebx
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e408a:
lea eax, [ebx + ebp*1]
mov edi, ebx
mov byte ptr [eax], 0
mov cl, byte ptr [ebx]
test cl, cl
je short loc_7e40a0
loc_7e4098:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_7e4098
loc_7e40a0:
inc edi
cmp edi, eax
jb short loc_7e40c2
push ebx
push esi
call near ptr sub_7dec70
push offset aMalformedIccpC
push esi
call near ptr sub_7d3510
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e40c2:
mov al, byte ptr [edi]
inc edi
test al, al
mov byte ptr [esp + 01Ch], al
je short loc_7e40e0
push offset aIgnoringNonzer
push esi
call near ptr sub_7d3510
add esp, 8
mov byte ptr [esp + 01Ch], 0
loc_7e40e0:
mov ebp, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 024h]
lea eax, [esp + 024h]
sub edi, ebx
push eax
push edi
and ebp, 0FFh
push ecx
push ebx
push ebp
push esi
call near ptr sub_7e1c90
mov ebx, eax
mov eax, dword ptr [esp + 03Ch]
sub eax, edi
add esp, 018h
cmp eax, 4
jae short loc_7e412c
push ebx
push esi
call near ptr sub_7dec70
push offset aProfileSizeFie
push esi
call near ptr sub_7d3510
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e412c:
movsx ecx, byte ptr [edi + ebx*1]
lea edx, [edi + ebx*1]
shl ecx, 8
movsx edi, byte ptr [edx + 1]
or ecx, edi
movsx edi, byte ptr [edx + 2]
shl ecx, 8
or ecx, edi
movsx edi, byte ptr [edx + 3]
shl ecx, 8
or ecx, edi
cmp ecx, eax
jae short loc_7e4175
mov eax, ecx
loc_7e4154:
push eax
push edx
mov edx, dword ptr [esp + 028h]
push ebp
push ebx
push edx
push esi
call near ptr sub_7d2330
push ebx
push esi
call near ptr sub_7dec70
add esp, 020h
loc_7e416d:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e4175:
jbe short loc_7e4154
push ebx
push esi
call near ptr sub_7dec70
push offset aIgnoringTrunca
push esi
call near ptr sub_7d3510
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
