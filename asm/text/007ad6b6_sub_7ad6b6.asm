.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern _isdigit:near
extern _tolower:near
extern aInvalidRegis_3:byte
extern aMaximumConstan:byte
extern aMaximumInputRe:byte
extern aMaximumSampler:byte
extern aOverlappingReg:byte
extern atoi:near
extern sub_7858e9:near
extern sub_7899a1:near
extern sub_7acf9e:near
public sub_7ad6b6
public loc_7ad6ce
public loc_7ad6ea
public loc_7ad700
public loc_7ad706
public loc_7ad710
public loc_7ad723
public loc_7ad73c
public loc_7ad742
public loc_7ad77d
public loc_7ad7df
public loc_7ad7e0
public loc_7ad7ff
public loc_7ad815
public loc_7ad84c
public loc_7ad860
public loc_7ad86f
public loc_7ad87d
public loc_7ad896
public loc_7ad89c
public loc_7ad8c1
public loc_7ad8e4
public loc_7ad8ed
public loc_7ad909
public loc_7ad920
public loc_7ad93c
public loc_7ad946
public loc_7ad94b
public loc_7ad952
public loc_7ad961
public loc_7ad970
public loc_7ad98b
public loc_7ad99e
public loc_7ad9b4
public loc_7ad9bd
public loc_7ad9d7
public loc_7ad9de
public loc_7ad9f3
public loc_7ad9fe
public loc_7ada69
public loc_7ada8d
public loc_7ada99
public loc_7adab6
public loc_7adabf
public loc_7adaca
public loc_7adad7
public loc_7adae1
public loc_7adaf8
public loc_7adb22
public loc_7adb40
public loc_7adb47
public loc_7adb4d
public loc_7adb59
public loc_7adb5f
public loc_7adb69
public loc_7adb74
public loc_7adb7b
public loc_7adb7d
public loc_7adb87
public loc_7adbbb
public loc_7adbbd
.text segment byte public use32 'CODE'
sub_7ad6b6:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
push esi
xor ebx, ebx
mov esi, ecx
cmp dword ptr [esi + 4], ebx
push edi
mov dword ptr [ebp - 018h], ebx
mov dword ptr [ebp - 8], ebx
jbe short loc_7ad742
loc_7ad6ce:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*4]
mov edx, dword ptr [eax + 4]
and dword ptr [eax + 010h], 0
test dh, 2
jne short loc_7ad73c
xor edi, edi
mov dword ptr [eax + 8], edi
cmp dword ptr [esi + 8], edi
jbe short loc_7ad706
loc_7ad6ea:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + edi*4]
cmp dword ptr [ecx], ebx
jne short loc_7ad700
mov ecx, dword ptr [ecx + 8]
inc ecx
cmp ecx, dword ptr [eax + 8]
jbe short loc_7ad700
mov dword ptr [eax + 8], ecx
loc_7ad700:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_7ad6ea
loc_7ad706:
test dl, dl
jns short loc_7ad710
and edx, 0FFFFFFDFh
mov dword ptr [eax + 4], edx
loc_7ad710:
mov ecx, dword ptr [eax + 4]
test cl, 8
je short loc_7ad723
test ch, 5
jne short loc_7ad723
and ecx, 0FFFFFFDFh
mov dword ptr [eax + 4], ecx
loc_7ad723:
mov ecx, dword ptr [eax + 4]
test cl, 040h
je short loc_7ad73c
test ch, 4
jne short loc_7ad73c
cmp dword ptr [eax + 8], 1
jne short loc_7ad73c
and ecx, 0FFFFFFDFh
mov dword ptr [eax + 4], ecx
loc_7ad73c:
inc ebx
cmp ebx, dword ptr [esi + 4]
jb short loc_7ad6ce
loc_7ad742:
mov edi, dword ptr [ebp + 0Ch]
shl edi, 3
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 4], eax
je near ptr loc_7adb40
and dword ptr [ebp - 0Ch], 0
mov ecx, edi
mov edi, dword ptr [ebp - 4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [esi + 4], 0
jbe near ptr loc_7ad86f
loc_7ad77d:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax + ecx*4]
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [ebp + 010h]
db 085h,0C1h ; test ecx, eax
je near ptr loc_7ad860
mov ecx, dword ptr [ebp + 014h]
db 085h,0C1h ; test ecx, eax
jne near ptr loc_7ad860
test al, 020h
je near ptr loc_7ad860
test ah, 4
je near ptr loc_7ad860
mov ebx, dword ptr [edi]
or dword ptr [edi + 010h], 0FFFFFFFFh
test ebx, ebx
je short loc_7ad7ff
movsx eax, byte ptr [ebx]
push eax
call near ptr _tolower
pop ecx
movsx ecx, byte ptr [ebp + 018h]
cmp ecx, eax
jne short loc_7ad7ff
movsx eax, byte ptr [ebx + 1]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7ad7ff
inc ebx
inc ebx
jmp short loc_7ad7e0
loc_7ad7df:
inc ebx
loc_7ad7e0:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_7ad7df
cmp byte ptr [ebx], al
jne short loc_7ad7ff
mov eax, dword ptr [edi]
inc eax
push eax
call near ptr atoi
pop ecx
mov dword ptr [edi + 010h], eax
loc_7ad7ff:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [edi + 010h], eax
jae near ptr loc_7ad920
and dword ptr [ebp - 010h], 0
cmp dword ptr [edi + 8], 0
jbe short loc_7ad860
loc_7ad815:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebp - 010h]
add eax, ecx
cmp eax, dword ptr [ebp + 0Ch]
jae near ptr loc_7adb47
mov ecx, dword ptr [ebp - 4]
lea ebx, [ecx + eax*8]
cmp dword ptr [ebx], 0
je short loc_7ad84c
push eax
movsx eax, byte ptr [ebp + 018h]
push eax
push offset aOverlappingReg
push 01194h
push 0
push esi
call near ptr sub_7899a1
add esp, 018h
loc_7ad84c:
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebx], eax
mov eax, dword ptr [ebp - 010h]
mov dword ptr [ebx + 4], eax
inc eax
cmp eax, dword ptr [edi + 8]
mov dword ptr [ebp - 010h], eax
jb short loc_7ad815
loc_7ad860:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [esi + 4]
jb near ptr loc_7ad77d
loc_7ad86f:
mov eax, dword ptr [esi + 4]
xor edx, edx
test eax, eax
jbe short loc_7ad89c
mov ecx, dword ptr [esi + 010h]
mov edi, eax
loc_7ad87d:
mov eax, dword ptr [ecx]
mov eax, dword ptr [eax + 4]
test dword ptr [ebp + 010h], eax
je short loc_7ad896
test dword ptr [ebp + 014h], eax
jne short loc_7ad896
test al, 020h
je short loc_7ad896
test ah, 4
jne short loc_7ad896
inc edx
loc_7ad896:
add ecx, 4
dec edi
jne short loc_7ad87d
loc_7ad89c:
mov eax, edx
shl eax, 2
push eax
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
mov dword ptr [ebp - 018h], ebx
je near ptr loc_7adb40
xor eax, eax
xor edi, edi
cmp dword ptr [esi + 4], eax
mov dword ptr [ebp - 014h], edi
jbe short loc_7ad8ed
loc_7ad8c1:
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx + 4]
test dword ptr [ebp + 010h], ecx
je short loc_7ad8e4
mov edx, dword ptr [ebp + 014h]
db 085h,0CAh ; test edx, ecx
jne short loc_7ad8e4
test cl, 020h
je short loc_7ad8e4
test ch, 4
jne short loc_7ad8e4
mov dword ptr [ebx + edi*4], eax
inc edi
loc_7ad8e4:
inc eax
cmp eax, dword ptr [esi + 4]
jb short loc_7ad8c1
mov dword ptr [ebp - 014h], edi
loc_7ad8ed:
push esi
push edi
push ebx
push offset sub_7acf9e
call near ptr sub_7858e9
and dword ptr [ebp - 010h], 0
test edi, edi
jbe near ptr loc_7ad9b4
mov dword ptr [ebp - 0Ch], ebx
loc_7ad909:
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + eax*4]
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_7ad970
mov edi, dword ptr [edx + 8]
jmp short loc_7ad946
loc_7ad920:
push dword ptr [edi]
push offset aInvalidRegis_3
push 0119Dh
push 0
push esi
call near ptr sub_7899a1
add esp, 014h
jmp near ptr loc_7adb74
loc_7ad93c:
mov ecx, dword ptr [ebp - 4]
cmp dword ptr [ecx + eax*8], 0
je short loc_7ad94b
inc eax
loc_7ad946:
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_7ad93c
loc_7ad94b:
cmp eax, dword ptr [ebp + 0Ch]
mov ecx, eax
jae short loc_7ad961
loc_7ad952:
mov ebx, dword ptr [ebp - 4]
cmp dword ptr [ebx + ecx*8], 0
jne short loc_7ad961
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_7ad952
loc_7ad961:
mov ebx, ecx
sub ebx, eax
cmp ebx, edi
jae short loc_7ad970
cmp ecx, dword ptr [ebp + 0Ch]
mov eax, ecx
jb short loc_7ad946
loc_7ad970:
mov ecx, dword ptr [edx + 8]
lea edi, [ecx + eax*1]
cmp edi, dword ptr [ebp + 0Ch]
ja near ptr loc_7adb22
xor edi, edi
test ecx, ecx
jbe short loc_7ad99e
mov ecx, dword ptr [ebp - 4]
lea ecx, [ecx + eax*8]
loc_7ad98b:
mov ebx, dword ptr [ebp - 0Ch]
mov ebx, dword ptr [ebx]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx], ebx
inc edi
add ecx, 8
cmp edi, dword ptr [edx + 8]
jb short loc_7ad98b
loc_7ad99e:
inc dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], 4
mov dword ptr [edx + 010h], eax
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebp - 014h]
jb near ptr loc_7ad909
loc_7ad9b4:
xor edx, edx
xor ecx, ecx
cmp dword ptr [esi + 8], edx
jbe short loc_7ad9d7
loc_7ad9bd:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ebx, dword ptr [esi + 010h]
mov edi, dword ptr [eax]
mov edi, dword ptr [ebx + edi*4]
mov edi, dword ptr [edi + 010h]
add dword ptr [eax + 8], edi
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_7ad9bd
loc_7ad9d7:
xor ecx, ecx
cmp dword ptr [esi + 4], edx
jbe short loc_7ad9f3
loc_7ad9de:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
mov edi, dword ptr [eax + 010h]
add dword ptr [eax + 8], edi
inc ecx
mov dword ptr [eax + 010h], edx
cmp ecx, dword ptr [esi + 4]
jb short loc_7ad9de
loc_7ad9f3:
xor ebx, ebx
cmp dword ptr [esi + 4], ebx
jbe near ptr loc_7adae1
loc_7ad9fe:
mov eax, dword ptr [esi + 010h]
mov edi, dword ptr [eax + ebx*4]
mov eax, dword ptr [edi + 4]
test dword ptr [ebp + 010h], eax
je near ptr loc_7adad7
test dword ptr [ebp + 014h], eax
jne near ptr loc_7adad7
test al, 020h
jne near ptr loc_7adad7
test ah, 4
jne near ptr loc_7adad7
mov eax, dword ptr [edi + 8]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
je near ptr loc_7adb40
mov ecx, dword ptr [edi + 8]
mov edi, dword ptr [ebp - 8]
and dword ptr [ebp - 0Ch], 0
shl ecx, 2
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [esi + 8], 0
jbe short loc_7adaca
mov edx, dword ptr [ebp - 8]
loc_7ada69:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax], ebx
jne short loc_7adabf
mov ecx, dword ptr [eax + 8]
cmp dword ptr [edx + ecx*4], -1
jne short loc_7adab6
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ecx
jbe near ptr loc_7adb47
mov edx, dword ptr [ebp - 4]
loc_7ada8d:
cmp dword ptr [edx + ecx*8], 0
je short loc_7ada99
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_7ada8d
loc_7ada99:
cmp ecx, dword ptr [ebp + 0Ch]
jae near ptr loc_7adb47
lea edx, [edx + ecx*8]
mov dword ptr [edx], ebx
mov edi, dword ptr [eax + 8]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [eax + 8]
mov edx, dword ptr [ebp - 8]
mov dword ptr [edx + edi*4], ecx
loc_7adab6:
mov ecx, dword ptr [eax + 8]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [eax + 8], ecx
loc_7adabf:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [esi + 8]
jb short loc_7ada69
loc_7adaca:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
and dword ptr [ebp - 8], 0
pop ecx
loc_7adad7:
inc ebx
cmp ebx, dword ptr [esi + 4]
jb near ptr loc_7ad9fe
loc_7adae1:
mov edi, dword ptr [ebp + 8]
cmp edi, -1
je near ptr loc_7adbbb
xor edx, edx
cmp dword ptr [esi + 8], edx
jbe near ptr loc_7adb87
loc_7adaf8:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ebx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ebx + ecx*4]
mov ecx, dword ptr [ecx + 4]
mov ebx, dword ptr [ebp + 010h]
db 085h,0CBh ; test ebx, ecx
je short loc_7adb7d
mov ebx, dword ptr [ebp + 014h]
db 085h,0CBh ; test ebx, ecx
jne short loc_7adb7d
test cl, cl
jns short loc_7adb7b
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax], ecx
jmp short loc_7adb7d
loc_7adb22:
cmp byte ptr [ebp + 018h], 076h
je short loc_7adb4d
cmp byte ptr [ebp + 018h], 063h
je short loc_7adb5f
cmp byte ptr [ebp + 018h], 073h
jne short loc_7adb74
push offset aMaximumSampler
push 011C2h
jmp short loc_7adb69
loc_7adb40:
mov esi, 08007000Eh
jmp short loc_7adbbd
loc_7adb47:
cmp byte ptr [ebp + 018h], 076h
jne short loc_7adb59
loc_7adb4d:
push offset aMaximumInputRe
push 0119Ah
jmp short loc_7adb69
loc_7adb59:
cmp byte ptr [ebp + 018h], 063h
jne short loc_7adb74
loc_7adb5f:
push offset aMaximumConstan
push 0119Bh
loc_7adb69:
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
loc_7adb74:
mov esi, 080004005h
jmp short loc_7adbbd
loc_7adb7b:
mov dword ptr [eax], edi
loc_7adb7d:
inc edx
cmp edx, dword ptr [esi + 8]
jb near ptr loc_7adaf8
loc_7adb87:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + edi*4]
and dword ptr [eax + 010h], 0
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ecx + 8], eax
cmp edi, dword ptr [esi + 054h]
jne short loc_7adbbb
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 050h]
mov ecx, dword ptr [edx + ecx*4]
and dword ptr [ecx + 010h], 0
mov ecx, dword ptr [esi + 050h]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [ecx + 8], eax
loc_7adbbb:
xor esi, esi
loc_7adbbd:
push dword ptr [ebp - 4]
call near ptr _ZdlPv
push dword ptr [ebp - 018h]
call near ptr _ZdlPv
push dword ptr [ebp - 8]
call near ptr _ZdlPv
add esp, 0Ch
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 014h
.text ends
end
