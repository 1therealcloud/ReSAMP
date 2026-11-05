.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_ikChainMan:byte
extern gta_empty_string:byte
extern sub_618750:near
public CTask_86DB48__m24
.text segment byte public use32 'CODE'
CTask_86DB48__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 03Ch]
push 3
push eax
sub esp, 0Ch
mov edx, esp
lea ecx, [esi + 030h]
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esi + 028h]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 02Ch]
movsx ecx, word ptr [esi + 016h]
push edx
push eax
push ecx
sub esp, 0Ch
mov eax, esp
lea edx, [esi + 01Ch]
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], edx
movsx eax, word ptr [esi + 018h]
push eax
push ecx
push 3
push offset gta_empty_string
mov ecx, offset g_ikChainMan
call near ptr sub_618750
mov dword ptr [esi + 010h], eax
test eax, eax
setne al
pop esi
ret 4
db 090h,090h,090h
.text ends
end
