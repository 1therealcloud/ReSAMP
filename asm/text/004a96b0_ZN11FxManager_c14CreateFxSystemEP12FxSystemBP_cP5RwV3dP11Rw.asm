.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZN10FxSystem_c11SetRateMultEf:near
extern _ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_:near
extern _ZN10FxSystem_cC2Ev:near
extern _ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _Znwj:near
extern _eh_handler_4a96b0:near
extern g_fx:byte
extern unk_a9af08:byte
extern unk_a9af0c:byte
public _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh
public loc_4a975a
public loc_4a9761
public loc_4a9783
public loc_4a97b7
public loc_4a97cd
public loc_4a97e1
public loc_4a97e8
public loc_4a97f0
.text segment byte public use32 'CODE'
_ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4a96b0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
xor edi, edi
cmp ebp, edi
mov ebx, ecx
je near ptr loc_4a975a
mov eax, dword ptr ds:[unk_a9af08]
mov esi, dword ptr [eax*4 + unk_a9af0c]
inc eax
mov dword ptr ds:[unk_a9af08], eax
mov edx, dword ptr [esi + 0Ch]
mov eax, 03F800000h
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esi + 038h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 030h], edi
or edx, 020003h
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esi + 0Ch], edx
mov ecx, dword ptr [eax]
mov dword ptr [esi + 030h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 034h], edx
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [esi + 038h], eax
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
add esp, 4
push ecx
push edx
push esi
push ebp
mov ecx, ebx
call near ptr _ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h
test al, al
jne short loc_4a9761
dec dword ptr ds:[unk_a9af08]
loc_4a975a:
xor eax, eax
jmp near ptr loc_4a97f0
loc_4a9761:
push 0104h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, edi
mov dword ptr [esp + 018h], edi
je short loc_4a9783
mov ecx, eax
call near ptr _ZN10FxSystem_cC2Ev
mov edi, eax
loc_4a9783:
mov eax, dword ptr [esp + 028h]
push eax
push esi
push ebp
mov ecx, edi
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_
push edi
lea ecx, [ebx + 0Ch]
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
test eax, eax
jne short loc_4a97b7
push 03F000000h
jmp short loc_4a97e1
loc_4a97b7:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jne short loc_4a97cd
push 03F400000h
jmp short loc_4a97e1
loc_4a97cd:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
jl short loc_4a97e8
push 03F800000h
loc_4a97e1:
mov ecx, edi
call near ptr _ZN10FxSystem_c11SetRateMultEf
loc_4a97e8:
dec dword ptr ds:[unk_a9af08]
mov eax, edi
loc_4a97f0:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
