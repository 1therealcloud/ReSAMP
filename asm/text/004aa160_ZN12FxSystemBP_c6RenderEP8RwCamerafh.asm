.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12FxSystemBP_c6RenderEP8RwCamerafh
public loc_4aa180
public loc_4aa19f
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_c6RenderEP8RwCamerafh:
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 01Bh]
xor esi, esi
test al, al
jle short loc_4aa19f
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 014h]
jmp short loc_4aa180
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4aa180:
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx]
push eax
push ebx
push 0
push ebp
call dword ptr [edx + 014h]
movsx ecx, byte ptr [edi + 01Bh]
inc esi
cmp esi, ecx
jl short loc_4aa180
pop ebp
pop ebx
loc_4aa19f:
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
