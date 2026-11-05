.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_8701A8__constructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN6CEventD2Ev:near
extern _eh_handler_6754d0:near
extern _vmt_CEvent_8701A8:byte
extern aTaskbeinshop:byte
extern g_ikChainMan:byte
extern random:near
extern sub_594a50:near
public CTask_870244__m30
public loc_675512
public loc_675515
public loc_6755b1
public loc_6755e1
public loc_675635
public loc_675642
public loc_675649
.text segment byte public use32 'CODE'
CTask_870244__m30:
push -1
push offset _eh_handler_6754d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 040h
push ebx
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 030h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
je near ptr loc_675649
mov esi, dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_675512
add eax, 030h
jmp short loc_675515
loc_675512:
lea eax, [esi + 4]
loc_675515:
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 014h]
push edx
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [eax]
push 040000000h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [edi + 028h]
push -1
mov dword ptr [edx + 8], eax
call near ptr sub_594a50
test al, al
je near ptr loc_675649
mov eax, dword ptr [esp + 0Ch]
cmp dword ptr [edi + 02Ch], eax
je near ptr loc_675649
mov al, byte ptr [eax]
cmp al, 8
jne short loc_6755e1
push 064h
push ebx
call near ptr random
add esp, 8
cmp eax, 032h
push ebx
jle short loc_6755b1
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push ebx
push ecx
push edx
lea ecx, [esp + 024h]
call near ptr _CEvent_8701A8__constructor
mov esi, dword ptr [esi + 047Ch]
push ebx
lea eax, [esp + 018h]
push eax
lea ecx, [esi + 068h]
mov dword ptr [esp + 05Ch], ebx
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 014h], offset _vmt_CEvent_8701A8
lea ecx, [esp + 014h]
jmp near ptr loc_675635
loc_6755b1:
mov ecx, dword ptr [esp + 010h]
push 3
push 01F4h
push 03E800000h
push 1
add ecx, 4
push ecx
push -1
push 0BB8h
push ebx
push esi
push offset aTaskbeinshop
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
jmp short loc_675642
loc_6755e1:
cmp al, 9
jne short loc_675642
push 064h
push ebx
call near ptr random
add esp, 8
cmp eax, 050h
jle short loc_675642
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebx
push edx
push eax
lea ecx, [esp + 040h]
mov byte ptr [edi + 030h], bl
call near ptr _CEvent_8701A8__constructor
mov esi, dword ptr [esi + 047Ch]
push ebx
lea ecx, [esp + 034h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 05Ch], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 030h], offset _vmt_CEvent_8701A8
lea ecx, [esp + 030h]
loc_675635:
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN6CEventD2Ev
loc_675642:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edi + 02Ch], edx
loc_675649:
mov ecx, dword ptr [esp + 04Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 04Ch
ret 4
db 090h,090h,090h
.text ends
end
