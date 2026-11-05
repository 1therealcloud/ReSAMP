.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z15RwImageMakeMaskP7RwImage
public loc_802a57
public loc_802a60
public loc_802a72
public loc_802a7e
public loc_802a8c
public loc_802aa8
public loc_802ab9
public loc_802acb
public loc_802ad7
public loc_802ae0
.text segment byte public use32 'CODE'
_Z15RwImageMakeMaskP7RwImage:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, 4
je short loc_802aa8
cmp ecx, 8
je short loc_802aa8
cmp ecx, 020h
jne near ptr loc_802ae0
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 014h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
jle near ptr loc_802ae0
mov ecx, dword ptr [ebp + 4]
push ebx
loc_802a57:
xor esi, esi
test ecx, ecx
jle short loc_802a8c
lea edx, [eax + 2]
loc_802a60:
xor ebx, ebx
xor ecx, ecx
mov bl, byte ptr [edx - 1]
mov cl, byte ptr [edx - 2]
mov edi, ebx
cmp edi, ecx
jle short loc_802a72
mov ecx, edi
loc_802a72:
xor ebx, ebx
mov bl, byte ptr [edx]
mov edi, ebx
cmp edi, ecx
jle short loc_802a7e
mov ecx, edi
loc_802a7e:
mov byte ptr [edx + 1], cl
mov ecx, dword ptr [ebp + 4]
inc esi
add edx, 4
cmp esi, ecx
jl short loc_802a60
loc_802a8c:
mov ebx, dword ptr [ebp + 010h]
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [ebp + 8]
add eax, ebx
inc edx
cmp edx, esi
mov dword ptr [esp + 014h], edx
jl short loc_802a57
pop ebx
pop edi
mov eax, ebp
pop esi
pop ebp
ret
loc_802aa8:
mov esi, 1
mov eax, dword ptr [ebp + 018h]
shl esi, cl
test esi, esi
jle short loc_802ae0
lea edx, [eax + 2]
loc_802ab9:
xor eax, eax
xor ecx, ecx
mov al, byte ptr [edx - 1]
mov cl, byte ptr [edx - 2]
mov edi, eax
cmp edi, ecx
jle short loc_802acb
mov ecx, edi
loc_802acb:
xor eax, eax
mov al, byte ptr [edx]
mov edi, eax
cmp edi, ecx
jle short loc_802ad7
mov ecx, edi
loc_802ad7:
mov byte ptr [edx + 1], cl
add edx, 4
dec esi
jne short loc_802ab9
loc_802ae0:
pop edi
mov eax, ebp
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
