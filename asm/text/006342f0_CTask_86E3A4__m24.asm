.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_ikChainMan:byte
extern gta_empty_string:byte
extern sub_618750:near
public CTask_86E3A4__m24
.text segment byte public use32 'CODE'
CTask_86E3A4__m24:
push esi
mov esi, ecx
mov edx, dword ptr [esi + 058h]
mov ecx, dword ptr [esi + 03Ch]
push edi
push 3
push ecx
xor eax, eax
test edx, edx
setne al
sub esp, 0Ch
mov ecx, esp
lea edx, [esi + 030h]
mov edi, dword ptr [edx]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
push ecx
push edx
push 4
sub esp, 0Ch
mov edx, esp
lea ecx, [esi + 01Ch]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
movsx edx, word ptr [esi + 018h]
mov ecx, dword ptr [esp + 038h]
push edx
push ecx
inc eax
push eax
push offset gta_empty_string
mov ecx, offset g_ikChainMan
mov word ptr [esi + 016h], 4
call near ptr sub_618750
mov dword ptr [esi + 010h], eax
test eax, eax
pop edi
setne al
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
