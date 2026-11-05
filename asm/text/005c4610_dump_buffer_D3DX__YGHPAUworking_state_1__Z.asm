.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?dump_buffer@D3DX@@YGHPAUworking_state@1@@Z
public loc_5c4624
.text segment byte public use32 'CODE'
?dump_buffer@D3DX@@YGHPAUworking_state@1@@Z:
mov eax, dword ptr [edi + 020h]
push esi
mov esi, dword ptr [eax + 018h]
push eax
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
jne short loc_5c4624
pop esi
ret
loc_5c4624:
mov eax, dword ptr [esi]
mov dword ptr [edi], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr [edi + 4], ecx
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
