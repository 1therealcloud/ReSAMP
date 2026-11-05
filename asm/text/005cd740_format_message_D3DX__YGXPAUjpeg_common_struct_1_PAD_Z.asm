.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sprintf:near
public ?format_message@D3DX@@YGXPAUjpeg_common_struct@1@PAD@Z
public loc_5cd75c
public loc_5cd779
public loc_5cd77d
public loc_5cd785
public loc_5cd790
public loc_5cd79c
public loc_5cd7cd
.text segment byte public use32 'CODE'
?format_message@D3DX@@YGXPAUjpeg_common_struct@1@PAD@Z:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
push esi
push edi
jle short loc_5cd75c
cmp ecx, dword ptr [eax + 074h]
jg short loc_5cd75c
mov edx, dword ptr [eax + 070h]
mov edx, dword ptr [edx + ecx*4]
jmp short loc_5cd779
loc_5cd75c:
mov esi, dword ptr [eax + 078h]
test esi, esi
je short loc_5cd77d
mov edx, dword ptr [eax + 07Ch]
cmp ecx, edx
jl short loc_5cd77d
cmp ecx, dword ptr [eax + 080h]
jg short loc_5cd77d
mov edi, ecx
sub edi, edx
mov edx, dword ptr [esi + edi*4]
loc_5cd779:
test edx, edx
jne short loc_5cd785
loc_5cd77d:
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [eax + 070h]
mov edx, dword ptr [ecx]
loc_5cd785:
mov cl, byte ptr [edx]
test cl, cl
mov esi, edx
je short loc_5cd79c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cd790:
inc esi
cmp cl, 025h
je short loc_5cd7cd
mov cl, byte ptr [esi]
test cl, cl
jne short loc_5cd790
loc_5cd79c:
mov ecx, dword ptr [eax + 034h]
push ecx
mov ecx, dword ptr [eax + 030h]
push ecx
mov ecx, dword ptr [eax + 02Ch]
push ecx
mov ecx, dword ptr [eax + 028h]
push ecx
mov ecx, dword ptr [eax + 024h]
push ecx
mov ecx, dword ptr [eax + 020h]
push ecx
mov ecx, dword ptr [eax + 01Ch]
mov eax, dword ptr [eax + 018h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push eax
push edx
push ecx
call near ptr sprintf
add esp, 028h
pop edi
pop esi
ret
loc_5cd7cd:
cmp byte ptr [esi], 073h
jne short loc_5cd79c
add eax, 018h
push eax
push edx
mov edx, dword ptr [esp + 018h]
push edx
call near ptr sprintf
add esp, 0Ch
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
