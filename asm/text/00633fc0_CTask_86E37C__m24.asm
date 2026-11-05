.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_ikChainMan:byte
extern gta_empty_string:byte
extern sub_618520:near
extern sub_618750:near
public CTask_86E37C__m24
public loc_634034
.text segment byte public use32 'CODE'
CTask_86E37C__m24:
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 059h]
mov ecx, dword ptr [esi + 03Ch]
push eax
push ecx
sub esp, 0Ch
mov eax, esp
lea edx, [esi + 030h]
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esi + 028h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi + 02Ch]
push eax
push ecx
push 4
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
push 0
push offset gta_empty_string
mov ecx, offset g_ikChainMan
mov word ptr [esi + 016h], 4
call near ptr sub_618750
test eax, eax
mov dword ptr [esi + 010h], eax
jne short loc_634034
xor al, al
pop esi
ret 4
loc_634034:
push 1
push 0
push 1
push 0
push 5
mov ecx, eax
call near ptr sub_618520
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
