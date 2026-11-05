.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAEStreamTransformer10InitialiseEv
public loc_4f17b0
.text segment byte public use32 'CODE'
_ZN20CAEStreamTransformer10InitialiseEv:
sub esp, 010h
push esi
push edi
mov esi, ecx
lea edi, [esp + 8]
xor eax, eax
mov byte ptr [esp + 8], 0EAh
mov byte ptr [esp + 9], 03Bh
mov byte ptr [esp + 0Ah], 0C6h
mov byte ptr [esp + 0Bh], 0A2h
mov byte ptr [esp + 0Ch], 09Eh
mov byte ptr [esp + 0Dh], 0ADh
mov byte ptr [esp + 0Eh], 012h
mov byte ptr [esp + 0Fh], 0F4h
mov byte ptr [esp + 010h], 040h
mov byte ptr [esp + 011h], 0B9h
mov byte ptr [esp + 012h], 0DDh
mov byte ptr [esp + 013h], 028h
mov byte ptr [esp + 014h], 091h
mov byte ptr [esp + 015h], 0E5h
mov byte ptr [esp + 016h], 0F1h
mov byte ptr [esp + 017h], 0FEh
sub edi, esi
nop
loc_4f17b0:
lea edx, [eax + esi*1]
mov cl, byte ptr [edi + edx*1]
xor cl, al
inc eax
cmp eax, 010h
mov byte ptr [edx], cl
jl short loc_4f17b0
pop edi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
