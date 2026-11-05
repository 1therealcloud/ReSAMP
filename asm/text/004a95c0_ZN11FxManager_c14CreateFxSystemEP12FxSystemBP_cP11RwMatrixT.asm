.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11SetRateMultEf:near
extern _ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_:near
extern _ZN10FxSystem_cC2Ev:near
extern _ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _Znwj:near
extern _eh_handler_4a95c0:near
extern g_fx:byte
public _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP11RwMatrixTagS3_h
public loc_4a9600
public loc_4a9607
public loc_4a9629
public loc_4a965d
public loc_4a9673
public loc_4a9687
public loc_4a968e
public loc_4a9690
.text segment byte public use32 'CODE'
_ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP11RwMatrixTagS3_h:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4a95c0
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
xor esi, esi
cmp ebx, esi
push edi
mov edi, ecx
je short loc_4a9600
mov eax, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push eax
push ebp
push ecx
push ebx
mov ecx, edi
call near ptr _ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h
test al, al
jne short loc_4a9607
loc_4a9600:
xor eax, eax
jmp near ptr loc_4a9690
loc_4a9607:
push 0104h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], esi
je short loc_4a9629
mov ecx, eax
call near ptr _ZN10FxSystem_cC2Ev
mov esi, eax
loc_4a9629:
mov edx, dword ptr [esp + 024h]
push ebp
push edx
push ebx
mov ecx, esi
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_
push esi
lea ecx, [edi + 0Ch]
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
test eax, eax
jne short loc_4a965d
push 03F000000h
jmp short loc_4a9687
loc_4a965d:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jne short loc_4a9673
push 03F400000h
jmp short loc_4a9687
loc_4a9673:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
jl short loc_4a968e
push 03F800000h
loc_4a9687:
mov ecx, esi
call near ptr _ZN10FxSystem_c11SetRateMultEf
loc_4a968e:
mov eax, esi
loc_4a9690:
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
