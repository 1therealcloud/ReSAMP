.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _ZN10CStreaming12MakeSpaceForEi:near
extern _ZN10CStreaming24IHaveUsedStreamingMemoryEv:near
extern _ZN10CStreaming25ImGonnaUseStreamingMemoryEv:near
extern _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic:near
extern _ZN14CGrassRenderer20SetCloseFarAlphaDistEff:near
extern _ZN9CPlantMgr12ReloadConfigEv:near
extern _ZN9CPlantMgr18PC_PlantModelsTab0E:byte
extern _ZN9CPlantMgr18PC_PlantModelsTab1E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab0E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab1E:byte
extern _ZN9CPlantMgr20PC_PlantModelSlotTabE:byte
extern _ZN9CPlantMgr22PC_PlantSlotTextureTabE:byte
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aGras07si:byte
extern aGrass0_1_dff:byte
extern aGrass0_2_dff:byte
extern aGrass0_3_dff:byte
extern aGrass0_4_dff:byte
extern aGrass1_1_dff:byte
extern aGrass1_2_dff:byte
extern aGrass1_3_dff:byte
extern aGrass1_4_dff:byte
extern aGrass_pc:byte
extern aModelsGrassPla:byte
extern aTxgrass0_0:byte
extern aTxgrass0_1:byte
extern aTxgrass0_2:byte
extern aTxgrass0_3:byte
extern aTxgrass1_0:byte
extern aTxgrass1_1:byte
extern aTxgrass1_2:byte
extern aTxgrass1_3:byte
extern g_texture_gras07Si_:byte
extern loadGrassModelSet_:near
extern unk_c039a4:byte
extern unk_c039a8:byte
extern unk_c039ac:byte
extern unk_c039b4:byte
extern unk_c039b8:byte
extern unk_c039bc:byte
extern unk_c039e4:byte
extern unk_c039e8:byte
extern unk_c039ec:byte
extern unk_c03a34:byte
extern unk_c03a38:byte
extern unk_c03a3c:byte
public _ZN9CPlantMgr10InitialiseEv
public loc_5dd920
public loc_5dd958
public loc_5ddaad
public loc_5ddab4
.text segment byte public use32 'CODE'
_ZN9CPlantMgr10InitialiseEv:
sub esp, 010h
call near ptr _ZN9CPlantMgr12ReloadConfigEv
test al, al
jne short loc_5dd920
add esp, 010h
ret
loc_5dd920:
push esi
push 08800h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aGrass_pc
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 8
cmp esi, -1
jne short loc_5dd958
push offset aGrass_pc
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_5dd958:
push ebx
push offset aModelsGrassPla
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aTxgrass0_0
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
mov bl, 011h
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass0_1
mov dword ptr ds:[_ZN9CPlantMgr19PC_PlantTextureTab0E], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass0_2
mov dword ptr ds:[unk_c039a4], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass0_3
mov dword ptr ds:[unk_c039a8], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass1_0
mov dword ptr ds:[unk_c039ac], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass1_1
mov dword ptr ds:[_ZN9CPlantMgr19PC_PlantTextureTab1E], eax
call near ptr _Z13RwTextureReadPKcS0_
add esp, 040h
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass1_2
mov dword ptr ds:[unk_c039b4], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aTxgrass1_3
mov dword ptr ds:[unk_c039b8], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aGras07si
mov dword ptr ds:[unk_c039bc], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
add esp, 018h
mov byte ptr [eax + 051h], bl
mov dword ptr ds:[g_texture_gras07Si_], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
mov ecx, offset _ZN9CPlantMgr19PC_PlantTextureTab0E
mov eax, offset _ZN9CPlantMgr19PC_PlantTextureTab1E
mov dword ptr ds:[_ZN9CPlantMgr22PC_PlantSlotTextureTabE], ecx
mov dword ptr ds:[unk_c039e4], eax
mov dword ptr ds:[unk_c039e8], ecx
mov dword ptr ds:[unk_c039ec], eax
lea eax, [esp + 8]
mov ecx, offset _ZN9CPlantMgr18PC_PlantModelsTab0E
mov dword ptr [esp + 8], offset aGrass0_1_dff
mov dword ptr [esp + 0Ch], offset aGrass0_2_dff
mov dword ptr [esp + 010h], offset aGrass0_3_dff
mov dword ptr [esp + 014h], offset aGrass0_4_dff
call near ptr loadGrassModelSet_
pop ebx
test al, al
jne short loc_5ddab4
loc_5ddaad:
xor al, al
pop esi
add esp, 010h
ret
loc_5ddab4:
mov esi, offset _ZN9CPlantMgr18PC_PlantModelsTab1E
lea eax, [esp + 4]
mov ecx, esi
mov dword ptr [esp + 4], offset aGrass1_1_dff
mov dword ptr [esp + 8], offset aGrass1_2_dff
mov dword ptr [esp + 0Ch], offset aGrass1_3_dff
mov dword ptr [esp + 010h], offset aGrass1_4_dff
call near ptr loadGrassModelSet_
test al, al
je short loc_5ddaad
push offset _ZN9CPlantMgr18PC_PlantModelsTab0E
push 0
mov dword ptr ds:[_ZN9CPlantMgr20PC_PlantModelSlotTabE], offset _ZN9CPlantMgr18PC_PlantModelsTab0E
mov dword ptr ds:[unk_c03a34], esi
mov dword ptr ds:[unk_c03a38], offset _ZN9CPlantMgr18PC_PlantModelsTab0E
mov dword ptr ds:[unk_c03a3c], esi
call near ptr _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic
mov eax, dword ptr ds:[_ZN9CPlantMgr20PC_PlantModelSlotTabE]
push eax
push 1
call near ptr _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic
mov ecx, dword ptr ds:[_ZN9CPlantMgr20PC_PlantModelSlotTabE]
push ecx
push 2
call near ptr _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic
mov edx, dword ptr ds:[_ZN9CPlantMgr20PC_PlantModelSlotTabE]
push edx
push 3
call near ptr _ZN14CGrassRenderer17SetPlantModelsTabEjPP8RpAtomic
push 042700000h
push 040400000h
call near ptr _ZN14CGrassRenderer20SetCloseFarAlphaDistEff
add esp, 028h
mov al, 1
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
