.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?expand_bottom_edge@D3DX@@YGXPAPAEIHH@Z
public loc_5c76f0
public loc_5c7709
.text segment byte public use32 'CODE'
?expand_bottom_edge@D3DX@@YGXPAPAEIHH@Z:
push esi
mov esi, eax
cmp esi, ebx
jge short loc_5c7709
push ebp
lea ebp, [esi - 1]
jmp short loc_5c76f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c76f0:
mov eax, dword ptr [esp + 0Ch]
push eax
push 1
push esi
push edi
push ebp
push edi
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
add esp, 018h
inc esi
cmp esi, ebx
jl short loc_5c76f0
pop ebp
loc_5c7709:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
