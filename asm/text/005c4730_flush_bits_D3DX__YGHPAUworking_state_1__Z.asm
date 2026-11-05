.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z:near
public ?flush_bits@D3DX@@YGHPAUworking_state@1@@Z
public loc_5c4748
.text segment byte public use32 'CODE'
?flush_bits@D3DX@@YGHPAUworking_state@1@@Z:
push esi
mov esi, eax
push 07Fh
mov eax, 7
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
jne short loc_5c4748
pop esi
ret
loc_5c4748:
xor eax, eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
