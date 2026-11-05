.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLocaleInfoA@16:byte
extern a040a:byte
extern a1252:byte
extern aEsp:byte
extern aEsp_0:byte
extern strncpy:near
extern unk_88c808:byte
extern unk_88c814:byte
extern unk_88c81c:byte
extern unk_88c824:byte
public _crtGetLocaleInfoA@16
public loc_830705
public loc_830727
public loc_83072a
public loc_83072e
public loc_83073e
public loc_830745
public loc_830772
public loc_83077d
public loc_830788
public loc_830792
public loc_83079c
public loc_8307a6
public loc_8307ae
.text segment byte public use32 'CODE'
_crtGetLocaleInfoA@16:
push ebp
mov ebp, esp
push ebx
push esi
push edi
push 01Ah
xor esi, esi
pop edi
loc_830705:
mov ebx, dword ptr [ebp + 014h]
lea eax, [edi + esi*1]
cdq
sub eax, edx
sar eax, 1
mov ecx, eax
imul ecx, ecx, 02Ch
mov ecx, dword ptr [ecx + unk_88c808]
cmp dword ptr [ebp + 8], ecx
je short loc_830745
jae short loc_830727
lea edi, [eax - 1]
jmp short loc_83072a
loc_830727:
lea esi, [eax + 1]
loc_83072a:
cmp esi, edi
jle short loc_830705
loc_83072e:
push ebx
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoA@16]
loc_83073e:
pop edi
pop esi
pop ebx
pop ebp
ret 010h
loc_830745:
mov ecx, dword ptr [ebp + 0Ch]
dec ecx
je short loc_8307a6
dec ecx
dec ecx
je short loc_83079c
sub ecx, 4
je short loc_830792
sub ecx, 4
je short loc_830788
sub ecx, 0FF6h
je short loc_83077d
dec ecx
je short loc_830772
dec ecx
dec ecx
jne short loc_83072e
imul eax, eax, 02Ch
add eax, offset a1252
jmp short loc_8307ae
loc_830772:
imul eax, eax, 02Ch
mov eax, dword ptr [eax + unk_88c81c]
jmp short loc_8307ae
loc_83077d:
imul eax, eax, 02Ch
mov eax, dword ptr [eax + unk_88c814]
jmp short loc_8307ae
loc_830788:
imul eax, eax, 02Ch
add eax, offset unk_88c824
jmp short loc_8307ae
loc_830792:
imul eax, eax, 02Ch
add eax, offset aEsp_0
jmp short loc_8307ae
loc_83079c:
imul eax, eax, 02Ch
add eax, offset aEsp
jmp short loc_8307ae
loc_8307a6:
imul eax, eax, 02Ch
add eax, offset a040a
loc_8307ae:
test eax, eax
je near ptr loc_83072e
cmp ebx, 1
jl near ptr loc_83072e
mov esi, dword ptr [ebp + 010h]
lea ecx, [ebx - 1]
push ecx
push eax
push esi
call near ptr strncpy
and byte ptr [esi + ebx*1 - 1], 0
xor eax, eax
add esp, 0Ch
inc eax
jmp near ptr loc_83073e
.text ends
end
