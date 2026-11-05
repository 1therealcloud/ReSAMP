.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtLCMapStringA:near
extern ___isctype_mt:near
public ___toupper_mt
public loc_82396a
public loc_823986
public loc_823990
public loc_823994
public loc_8239b5
public loc_8239bf
public loc_8239ee
public loc_8239fb
public loc_823a08
public loc_823a0a
.text segment byte public use32 'CODE'
___toupper_mt:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + 014h], 0
je near ptr loc_8239fb
cmp dword ptr [esi + 024h], 0
je short loc_82396a
cmp ebx, 07Fh
jbe near ptr loc_8239fb
loc_82396a:
cmp ebx, 0100h
jae short loc_823994
cmp dword ptr [esi + 028h], 1
jle short loc_823986
push 2
push ebx
push esi
call near ptr ___isctype_mt
add esp, 0Ch
jmp short loc_823990
loc_823986:
mov eax, dword ptr [esi + 048h]
movzx eax, byte ptr [eax + ebx*2]
and eax, 2
loc_823990:
test eax, eax
je short loc_823a08
loc_823994:
mov edx, dword ptr [esi + 048h]
mov eax, ebx
sar eax, 8
movzx ecx, al
test byte ptr [edx + ecx*2 + 1], 080h
je short loc_8239b5
and byte ptr [ebp + 0Ah], 0
push 2
mov byte ptr [ebp + 8], al
mov byte ptr [ebp + 9], bl
pop eax
jmp short loc_8239bf
loc_8239b5:
and byte ptr [ebp + 9], 0
xor eax, eax
mov byte ptr [ebp + 8], bl
inc eax
loc_8239bf:
push 1
push dword ptr [esi + 4]
lea ecx, [ebp - 4]
push 3
push ecx
push eax
lea eax, [ebp + 8]
push eax
push 0200h
push dword ptr [esi + 014h]
call near ptr ___crtLCMapStringA
add esp, 020h
test eax, eax
je short loc_823a08
cmp eax, 1
jne short loc_8239ee
movzx eax, byte ptr [ebp - 4]
jmp short loc_823a0a
loc_8239ee:
movzx ecx, byte ptr [ebp - 3]
xor eax, eax
mov ah, byte ptr [ebp - 4]
or eax, ecx
jmp short loc_823a0a
loc_8239fb:
cmp ebx, 061h
jl short loc_823a08
cmp ebx, 07Ah
lea eax, [ebx - 020h]
jle short loc_823a0a
loc_823a08:
mov eax, ebx
loc_823a0a:
pop esi
pop ebx
leave
ret
.text ends
end
